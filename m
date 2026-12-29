From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-notification: 0.9.4 -> 0.10.0
Date: Tue, 29 Dec 2026 20:31:53 +0000
Message-ID: <609097.patch.53c017ca6401@nixpkgs.nixlore.dev>
In-Reply-To: <609097@nixpkgs.nixlore.dev>
References: <609097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609097/commits/53c017ca6401cf84fd53f1c647e053de3bd109dd
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-notification/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 345fee823947..06518093125f 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -3,9 +3,7 @@
   stdenv,
   pkg-config,
   fetchFromGitHub,
-  file,
   iniparser,
-  ffmpeg,
   libnotify,
   libmpdclient,
   discount,
@@ -15,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd-notification";
-  version = "0.9.4";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "eworm-de";
     repo = "mpd-notification";
     rev = finalAttrs.version;
-    hash = "sha256-MzQX4rR+aGUNkKCGE+NuFTOM1TnPvT1dgYqSXZOD+GA=";
+    hash = "sha256-/0vAHbyNhFk0Hw+TnhCixmdfZCyrMFeqrfsthW//ss8=";
   };
 
   nativeBuildInputs = [
@@ -32,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     iniparser
     libnotify
-    file
-    ffmpeg
     libmpdclient
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [
