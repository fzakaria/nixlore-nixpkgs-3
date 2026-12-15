From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camera-streamer: fix libcamera-related build failure
Date: Tue, 15 Dec 2026 20:24:14 +0000
Message-ID: <602939.patch.e4964d224b24@nixpkgs.nixlore.dev>
In-Reply-To: <602939@nixpkgs.nixlore.dev>
References: <602939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602939/commits/e4964d224b24ffa6eaeea91de346c105669795ed
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camera-streamer/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
index 60c21ecf6d88..da19f6ff27bb 100644
--- a/pkgs/by-name/ca/camera-streamer/package.nix
+++ b/pkgs/by-name/ca/camera-streamer/package.nix
@@ -12,8 +12,9 @@
   live555,
   openssl,
   v4l-utils,
+  fetchpatch,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "camera-streamer";
   version = "0.4.2";
 
@@ -22,11 +23,19 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ayufan";
     repo = "camera-streamer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-umU8Rp8+wUvQCNK8OpgND/6gPD013SB6sdXSLy5UGAQ=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    # remove with the next release after 0.4.2
+    (fetchpatch {
+      url = "https://github.com/ayufan/camera-streamer/commit/aec3311df52ec8e5c142ab19b27096f40d6474db.patch";
+      hash = "sha256-Ohk0pWa+WWbv73Rk3/7WHHT63aJ4gzeALSVhxn4IsxE=";
+    })
+  ];
+
   # not sure why the -Werror isn't being an issue for the project maintainer
   # my best guess is it's because the project README specifies
   # "Debian Bookworm" as a requirement which provides gcc12 by default
@@ -55,8 +64,8 @@ stdenv.mkDerivation rec {
   dontUseCmakeConfigure = true;
 
   makeFlags = [
-    "GIT_VERSION=${src.tag}"
-    "GIT_REVISION=${src.rev}"
+    "GIT_VERSION=${finalAttrs.src.tag}"
+    "GIT_REVISION=${finalAttrs.src.rev}"
   ];
 
   installPhase = ''
@@ -70,11 +79,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://github.com/ayufan/camera-streamer";
-    changelog = "https://github.com/ayufan/camera-streamer/releases/tag/v${version}";
+    changelog = "https://github.com/ayufan/camera-streamer/releases/tag/v${finalAttrs.version}";
     description = "High-performance low-latency camera streamer for Raspberry PI's";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ _30350n ];
     platforms = lib.platforms.linux;
     mainProgram = "camera-streamer";
   };
-}
+})
