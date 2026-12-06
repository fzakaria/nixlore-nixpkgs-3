From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] wine: conditionally include aarch64-linux in `badPlatforms`
Date: Sun, 06 Dec 2026 13:55:28 +0000
Message-ID: <598316.patch.0226a754a8c3@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316/commits/0226a754a8c3e8003a5e98b538d1fcbe57b8e477
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206135528.r_R8hv2NMdZi2USPKQEd9nqsrVGy6Vq02-6Fg3ze0oQ@z>

aarch64-linux needs to use LLVM when cross-compiling Wine’s PE DLLs.
---
 pkgs/applications/emulators/wine/base.nix | 34 ++++++++++++-----------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 9b586f484145..fa63f75b8847 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -86,22 +86,24 @@ let
 
   # Building Wine with these flags isn't supported on Darwin. Using any of them will result in an evaluation failures
   # because they will put Darwin in `meta.badPlatforms`.
-  badPlatforms = lib.optional (
-    !mingwSupport
-    || alsaSupport
-    || cairoSupport
-    || dbusSupport
-    || fontconfigSupport
-    || gtkSupport
-    || netapiSupport
-    || pulseaudioSupport
-    || udevSupport
-    || v4lSupport
-    || vaSupport
-    || waylandSupport
-    || x11Support
-    || xineramaSupport
-  ) "x86_64-darwin";
+  badPlatforms =
+    lib.optional (
+      !mingwSupport
+      || alsaSupport
+      || cairoSupport
+      || dbusSupport
+      || fontconfigSupport
+      || gtkSupport
+      || netapiSupport
+      || pulseaudioSupport
+      || udevSupport
+      || v4lSupport
+      || vaSupport
+      || waylandSupport
+      || x11Support
+      || xineramaSupport
+    ) "x86_64-darwin"
+    ++ lib.optional (!mingwSupport || !llvmSupport) "aarch64-linux";
 
   # Staging patches (from src.staging when useStaging is true)
   stagingPatches = src.staging or null;
