From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg 2.8: init at 2.8.1
Date: Sat, 07 Nov 2015 21:48:57 +0000
Message-ID: <10876.patch.1ee2054c378b@nixpkgs.nixlore.dev>
In-Reply-To: <10876@nixpkgs.nixlore.dev>
References: <10876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10876/commits/1ee2054c378bc5d8f292001abda72ade2291aade
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run locally.

This commit adds a `ffmpeg 2.8` branch with the init version being
`2.8.1`. `ffmpeg` points to `ffmpeg 2.8`.

The changelog can be found here:
https://github.com/FFmpeg/FFmpeg/blob/master/Changelog
---
 pkgs/development/libraries/ffmpeg/2.8.nix | 7 +++++++
 pkgs/top-level/all-packages.nix           | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/ffmpeg/2.8.nix

diff --git a/pkgs/development/libraries/ffmpeg/2.8.nix b/pkgs/development/libraries/ffmpeg/2.8.nix
new file mode 100644
index 000000000000..e585ea14997f
--- /dev/null
+++ b/pkgs/development/libraries/ffmpeg/2.8.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "${branch}.1";
+  branch = "2.8";
+  sha256 = "1qk6g2h993i0wgs9d2p3ahdc5bqr03mp74bk6r1zj6pfinr5mvg2";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7e1a48acec..b0ac646737c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6229,10 +6229,13 @@ let
   ffmpeg_2_7 = callPackage ../development/libraries/ffmpeg/2.7.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
+  ffmpeg_2_8 = callPackage ../development/libraries/ffmpeg/2.8.nix {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
   # Aliases
   ffmpeg_0 = ffmpeg_0_10;
   ffmpeg_1 = ffmpeg_1_2;
-  ffmpeg_2 = ffmpeg_2_7;
+  ffmpeg_2 = ffmpeg_2_8;
   ffmpeg = ffmpeg_2;
 
   ffmpeg-full = callPackage ../development/libraries/ffmpeg-full {
