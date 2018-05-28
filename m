From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qemu_test: Fix errmsg while writing video header
Date: Mon, 28 May 2018 07:07:41 +0000
Message-ID: <41165.patch.c27d3168d6ef@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/c27d3168d6ef98957e7e7c0a827728a567e80f65
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When writing with header_size - 1 we shouldn't check whether header_size
has been written. I also added an exit(1) to make sure this is fatal,
because otherwise things such as the issue here go completely unnoticed.

Signed-off-by: aszlig <aszlig@nix.build>
---
 pkgs/applications/virtualization/qemu/nixos-test-ui.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/nixos-test-ui.c b/pkgs/applications/virtualization/qemu/nixos-test-ui.c
index 841f64a5c01b..f6a44ee535e6 100644
--- a/pkgs/applications/virtualization/qemu/nixos-test-ui.c
+++ b/pkgs/applications/virtualization/qemu/nixos-test-ui.c
@@ -172,6 +172,7 @@ static void nixos_test_cleanup(void)
     "# please use the 'nixos-test-encode-video' binary from the\n" \
     "# 'qemu_test' package to encode it into another video format.\n" \
     "#\n"
+#define HEADER_SIZE sizeof(HEADER) - 1
 
 static void nixos_test_display_init(DisplayState *ds, DisplayOptions *o)
 {
@@ -195,9 +196,11 @@ static void nixos_test_display_init(DisplayState *ds, DisplayOptions *o)
      * with it.
      */
     if (lseek(outfd, 0, SEEK_END) == 0) {
-        if (qemu_write_full(outfd, HEADER, sizeof(HEADER) -1) != sizeof HEADER)
+        if (qemu_write_full(outfd, HEADER, HEADER_SIZE) != HEADER_SIZE) {
             fprintf(stderr, "Unable to write video file header to '%s'.\n",
                     o->capture_file);
+            exit(1);
+        }
     }
 
     /* We're using gzip here because we have a lot of repetition in frame data
