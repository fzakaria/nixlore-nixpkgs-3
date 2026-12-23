From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: fix /bin/speel reference on `linux`
Date: Wed, 23 Dec 2026 09:54:06 +0000
Message-ID: <606335.patch.9b53b378a866@nixpkgs.nixlore.dev>
In-Reply-To: <606335@nixpkgs.nixlore.dev>
References: <606335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606335/commits/9b53b378a866f74bc9d6c4cf4425df826c1d7239
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as https://hydra.nixos.org/log/96vclkzrn997nwq2g4k5k43js3spsy3l-d2-0.12.0.drv:

```
--- FAIL: TestVideoEncoderFailuresPreserveDestination (0.01s)
    --- FAIL: TestVideoEncoderFailuresPreserveDestination/render_failure (0.00s)
        video_encoder_test.go:124: written false, error write |1: broken pipe
            FFmpeg (libx264): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationrender_failure4264563653/001/ffmpeg: exec: line 2: /bin/sleep: not found
    --- FAIL: TestVideoEncoderFailuresPreserveDestination/canceled (0.00s)
        video_encoder_test.go:124: written false, error write |1: broken pipe
            FFmpeg (libvpx-vp9): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationcanceled175186101/001/ffmpeg: exec: line 2: /bin/sleep: not found
```
---
 pkgs/by-name/d2/d2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index bbc9648f2849..3e2f5de945bc 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   installAgentSkills,
+  coreutils,
   git,
   testers,
   d2,
@@ -20,6 +21,11 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-Ct+8Qnwj9jgkpDDGYW+h/6G12vCaZdHWBfyCcSLebIo=";
   };
 
+  postPatch = ''
+    substituteInPlace internal/d2cli/video_encoder_test.go \
+      --replace-fail 'exec /bin/sleep ' 'exec ${lib.getExe' coreutils "sleep"} '
+  '';
+
   # d2renderers/d2raster's TestRasterPackageHasNoIOCapabilities shells out to
   # `go list -mod=readonly -deps`, which bypasses the vendor directory and needs
   # a populated module cache.
