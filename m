From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: backport upstream mp3 encoder patch
Date: Mon, 28 Dec 2026 16:38:52 +0000
Message-ID: <608563.patch.22565b70985e@nixpkgs.nixlore.dev>
In-Reply-To: <608563@nixpkgs.nixlore.dev>
References: <608563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608563/commits/22565b70985eab6b8aaa6f34edb1bbcca7d9b1ee
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ffmpeg/ffmpeg-9.1-mp3-encoder-delay.patch | 76 +++++++++++++++++++
 pkgs/development/libraries/ffmpeg/generic.nix |  6 ++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/libraries/ffmpeg/ffmpeg-9.1-mp3-encoder-delay.patch

diff --git a/pkgs/development/libraries/ffmpeg/ffmpeg-9.1-mp3-encoder-delay.patch b/pkgs/development/libraries/ffmpeg/ffmpeg-9.1-mp3-encoder-delay.patch
new file mode 100644
index 000000000000..47f56cef532e
--- /dev/null
+++ b/pkgs/development/libraries/ffmpeg/ffmpeg-9.1-mp3-encoder-delay.patch
@@ -0,0 +1,76 @@
+From b0b86104e1cfa2fd6c186027cea67e1dfb65f10b Mon Sep 17 00:00:00 2001
+From: Romain Beauxis <romain.beauxis@gmail.com>
+Date: Thu, 19 Nov 2026 08:16:06 -0600
+Subject: [PATCH] avformat/mp3enc: sum encoder delay spread over several
+ packets
+
+Since c31a781412 the audio frame queue spreads the encoder delay over the
+skip samples of the leading packets. Only the first one was read, so a
+libmp3lame encode at 22050 Hz wrote a delay of 47 instead of 576.
+
+Sum them and subtract the decoder delay when writing the Xing header.
+
+Backport to FFmpeg 9.1: use the branch’s existing 528 + 1 decoder
+delay expression; omit the FATE reference update (test absent in 9.1).
+Upstream: https://github.com/FFmpeg/FFmpeg/commit/b0b86104e1cfa2fd6c186027cea67e1dfb65f10b
+
+diff --git a/libavformat/mp3enc.c b/libavformat/mp3enc.c
+index 6a60e325c4bd3..98b47ace95051 100644
+--- a/libavformat/mp3enc.c
++++ b/libavformat/mp3enc.c
+@@ -129,7 +129,8 @@ typedef struct MP3Context {
+     MPADecodeHeader2 *hdr;
+     MPADecodeHeader2 *xing_header;
+     MPADecodeHeader2 *first_frame;
+-    int delay;
++    int64_t delay;
++    int delay_done;
+     int64_t padding;
+ 
+     /* index of the audio stream */
+@@ -319,6 +320,13 @@ static void mp3_xing_add_frame(MP3Context *mp3, AVPacket *pkt)
+     }
+ }
+ 
++static int mp3_frame_samples(const MPADecodeHeader2 *hdr)
++{
++    if (hdr->layer == 1)
++        return 384;
++    return hdr->layer == 3 && hdr->lsf ? 576 : 1152;
++}
++
+ static int mp3_write_audio_packet(AVFormatContext *s, AVPacket *pkt)
+ {
+     MP3Context  *mp3 = s->priv_data;
+@@ -389,12 +397,17 @@ static int mp3_write_audio_packet(AVFormatContext *s, AVPacket *pkt)
+                                                 AV_PKT_DATA_SKIP_SAMPLES,
+                                                 &side_data_size);
+             if (side_data && side_data_size >= 10) {
++                uint32_t skip_samples   = AV_RL32(side_data);
+                 uint32_t discard_padding = AV_RL32(side_data + 4);
+-                /* Padding longer than a frame is spread over several packets. */
++                /* Delay and padding longer than a frame are spread over
++                 * several packets. */
++                if (!mp3->delay_done)
++                    mp3->delay += skip_samples;
++                /* Only fully skipped frames carry the delay over. */
++                mp3->delay_done |= skip_samples != mp3_frame_samples(mp3->xing_header);
+                 mp3->padding = discard_padding ? mp3->padding + discard_padding : 0;
+-                if (!mp3->delay)
+-                    mp3->delay =  FFMAX((int64_t)AV_RL32(side_data) - 528 - 1, 0);
+             } else {
++                mp3->delay_done = 1;
+                 mp3->padding = 0;
+             }
+         }
+@@ -508,7 +521,9 @@ static void mp3_update_xing(AVFormatContext *s)
+         }
+     }
+ 
+-    /* write encoder delay/padding */
++    /* The LAME tag stores the encoder delay only: remove the decoder delay
++     * included in the leading skip. */
++    mp3->delay = FFMAX(mp3->delay - (528 + 1), 0);
+     if (mp3->padding)
+         mp3->padding += 528 + 1;
+     if (mp3->delay >= 1 << 12) {
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 8f26712479ea..fdf4544cda43 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -498,6 +498,12 @@ stdenv.mkDerivation (
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/c54710db21c1827dbc3e47658a562525af0fe528";
           hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
         })
+      ]
+      ++ optionals (lib.versionAtLeast version "9.1") [
+        # (FFmpeg/FFmpeg@c31a781)  splits the MP3 encoder delay across packets, 
+        # but the muxer records only the first part.
+        # Should be fixed in a future release.
+        ./ffmpeg-9.1-mp3-encoder-delay.patch
       ];
 
     configurePlatforms = [ ];
