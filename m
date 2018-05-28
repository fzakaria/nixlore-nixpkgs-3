From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] qemu_test: Handle premature EOF in video encoder
Date: Mon, 28 May 2018 07:07:43 +0000
Message-ID: <41165.patch.227b3cf12d82@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/227b3cf12d82223c48441dd15a43a94384d3e6a5
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually quite common whenever video frames are written that a
signal can interrupt a call to write(). The first option that came into
my mind was to use sigprocmask() to make sure that we don't get
interrupted while writing the frame data. However this would also
introduce some overhead.

So instead, we're now just ignoring a frame update/switch whenever we
reach the end of the file, so we don't have that overhead and also only
loose one frame to the end of the video stream because we do actually
flush the gzip buffer in the atexit() handler.

Signed-off-by: aszlig <aszlig@nix.build>
---
 .../virtualization/qemu/encode-video.c        | 64 ++++++++++++++-----
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
index 9b0d46d6fea6..ce6bf71761d6 100644
--- a/pkgs/applications/virtualization/qemu/encode-video.c
+++ b/pkgs/applications/virtualization/qemu/encode-video.c
@@ -7,6 +7,11 @@
 
 #include <zlib.h>
 
+/* This is needed in order to distinguish between real errors and read failures
+ * indicating EOF, so that we can exit gracefully if errors happen.
+ */
+static bool is_error;
+
 struct bound_info {
     uint32_t width;
     uint32_t height;
@@ -65,18 +70,27 @@ static void *alloc_read(gzFile ifile, size_t len)
     void *buf;
     int i, readlen;
 
+    is_error = false;
+
     if ((buf = malloc(len)) == NULL) {
         fprintf(stderr, "Unable to allocate buffer for "
                 "intermediate video packet: %s\n", strerror(errno));
+        is_error = true;
         return NULL;
     }
 
     for (i = 0; i < len; i += readlen) {
         readlen = gzread(ifile, buf + i, len - i);
         if (readlen <= 0) {
-            fprintf(stderr, "Unable to read intermediate video packet with "
-                    "size %zu\n", len - i);
             free(buf);
+            /* Don't print an error because we want to make sure that whenever
+             * the stream ends prematurely, we still do have a valid video.
+             */
+            if (readlen < 0) {
+                fprintf(stderr, "Unable to read %zu bytes from input file.",
+                        len - i);
+                is_error = true;
+            }
             return NULL;
         }
     }
@@ -151,6 +165,7 @@ static struct packet_switch *parse_switch(gzFile ifile)
     if ((out = malloc(sizeof(struct packet_switch))) == NULL) {
         fprintf(stderr, "Unable to allocate packet_switch: %s\n",
                 strerror(errno));
+        is_error = true;
         free(buf);
         return NULL;
     }
@@ -171,6 +186,7 @@ static struct packet_switch *parse_switch(gzFile ifile)
         default:
             fprintf(stderr, "Unknown pixel format %d in switch directive.\n",
                     tmp_format);
+            is_error = true;
             free(out);
             return NULL;
     }
@@ -199,6 +215,7 @@ static struct packet_update *parse_update(gzFile ifile, uint8_t bpp)
     if ((out = malloc(sizeof(struct packet_update))) == NULL) {
         fprintf(stderr, "Unable to allocate packet_update: %s\n",
                 strerror(errno));
+        is_error = true;
         free(buf);
         return NULL;
     }
@@ -238,8 +255,12 @@ static struct bound_info *get_bounds(gzFile ifile)
         opcode = gzgetc(ifile);
         switch (opcode) {
             case 'S':
-                if ((sw = parse_switch(ifile)) == NULL)
-                    return NULL;
+                if ((sw = parse_switch(ifile)) == NULL) {
+                    if (is_error)
+                        return NULL;
+                    else
+                        goto eof;
+                }
                 bpp = sw->bpp;
                 if (sw->width > width)
                     width = sw->width;
@@ -248,21 +269,24 @@ static struct bound_info *get_bounds(gzFile ifile)
                 free(sw);
                 break;
             case 'U':
-                if ((up = parse_update(ifile, bpp)) == NULL)
-                    return NULL;
+                if ((up = parse_update(ifile, bpp)) == NULL) {
+                    if (is_error)
+                        return NULL;
+                    else
+                        goto eof;
+                }
                 if (start_time == 0)
                     start_time = up->timestamp;
                 if (gzseek(ifile, up->datalen, SEEK_CUR) == -1) {
-                    fputs("Unable to skip framedata\n", stderr);
                     free(up);
-                    return NULL;
+                    goto eof;
                 }
                 free(up);
                 frames++;
                 break;
             case -1:
                 if (gzeof(ifile))
-                    break;
+                    goto eof;
             default:
                 fprintf(stderr, "Unknown opcode 0x%02x when parsing "
                         "intermediate format.\n", opcode);
@@ -270,6 +294,8 @@ static struct bound_info *get_bounds(gzFile ifile)
         }
     }
 
+eof:
+
     if (width == 0 || height == 0) {
         fprintf(stderr, "Couldn't get size after processing %zu frames.\n",
                 frames);
@@ -377,8 +403,12 @@ static bool encode_frames(gzFile ifile, AVCodecContext *context,
                     free(sw);
                 }
 
-                if ((sw = parse_switch(ifile)) == NULL)
-                    goto out_err;
+                if ((sw = parse_switch(ifile)) == NULL) {
+                    if (is_error)
+                        goto out_err;
+                    else
+                        goto out;
+                }
 
                 /* We need to reinitialise this for *every* switch packet, not
                  * only for surfaces that have the target video size, because
@@ -402,12 +432,16 @@ static bool encode_frames(gzFile ifile, AVCodecContext *context,
                 if (sw == NULL)
                     continue;
 
-                if ((up = parse_update(ifile, sw->bpp)) == NULL)
-                    goto out_err;
+                if ((up = parse_update(ifile, sw->bpp)) == NULL) {
+                    if (is_error)
+                        goto out_err;
+                    else
+                        goto out;
+                }
 
                 if ((data = alloc_read(ifile, up->datalen)) == NULL) {
                     free(up);
-                    goto out_err;
+                    goto out;
                 }
 
                 if (!convert_endian(data, up->w * up->h, sw->bpp)) {
@@ -443,7 +477,7 @@ static bool encode_frames(gzFile ifile, AVCodecContext *context,
                 break;
             case -1:
                 if (gzeof(ifile))
-                    break;
+                    goto out;
             default:
                 fprintf(stderr, "Unknown opcode 0x%02x when parsing "
                         "intermediate format.\n", opcode);
