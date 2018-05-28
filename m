From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] qemu_test: Use NIX_BUILD_CORES in video encoding
Date: Mon, 28 May 2018 07:07:44 +0000
Message-ID: <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/725d2b08925c947ad1ea2b030d8436207599b3cf
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building with Nix there is a NIX_BUILD_CORES environment variable
set to either the default, which should be equal to av_cpu_count() or a
user-set value, so let's respect that.

If the value is 0 or unset (not inside a Nix build), we use
av_cpu_count() instead.

Signed-off-by: aszlig <aszlig@nix.build>
---
 .../virtualization/qemu/encode-video.c        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
index ce6bf71761d6..9131958165f7 100644
--- a/pkgs/applications/virtualization/qemu/encode-video.c
+++ b/pkgs/applications/virtualization/qemu/encode-video.c
@@ -538,6 +538,31 @@ static bool skip_header(int fd)
     return false;
 }
 
+static int get_thread_count(void)
+{
+    int threadcount;
+    char *tmp;
+
+    /* Use the value from NIX_BUILD_CORES and fall back to av_cpu_count() if
+     * it's either unset (when not within a Nix build process) or it's 0.
+     */
+    if ((tmp = getenv("NIX_BUILD_CORES")) == NULL)
+        threadcount = av_cpu_count();
+    else if ((threadcount = atoi(tmp)) == 0)
+        threadcount = av_cpu_count();
+
+    /* Use a maximum of 16 threads, otherwise libvpx bails out with a warning
+     * like this:
+     *
+     *   Application has requested 48 threads. Using a thread count greater
+     *   than 16 is not recommended.
+     */
+    if (threadcount > 16)
+        threadcount = 16;
+
+    return threadcount;
+}
+
 /* Small helper macro to ensure that error handling doesn't clutter up
  * readability.
  */
@@ -628,7 +653,7 @@ int main(int argc, char **argv)
     context->codec_id = fcontext->oformat->video_codec;
     context->time_base = (AVRational){1, 1000};
 
-    DICT_SET_INT(threads, av_cpu_count());
+    DICT_SET_INT(threads, get_thread_count());
 
     switch (context->codec_id) {
         case AV_CODEC_ID_VP8:
