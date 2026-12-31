From: "Xyehtz" <alejandro.garzb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cplay-ng: dependecy changed from mpv to mpv-unwrapped
Date: Thu, 31 Dec 2026 06:57:01 +0000
Message-ID: <609725.patch.9efc498e025e@nixpkgs.nixlore.dev>
In-Reply-To: <609725@nixpkgs.nixlore.dev>
References: <609725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609725/commits/9efc498e025edf1f77106dcdb85e84632feef941
X-GitHub-Login: Xyehtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cplay-ng/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
index 7aa68f7a8bdc..bfa21ec00718 100644
--- a/pkgs/by-name/cp/cplay-ng/package.nix
+++ b/pkgs/by-name/cp/cplay-ng/package.nix
@@ -3,10 +3,9 @@
   python3Packages,
   fetchFromGitHub,
   makeWrapper,
-  mpv,
+  mpv-unwrapped,
   pulseaudio,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cplay-ng";
   version = "5.6.0";
@@ -27,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     wrapProgram $out/bin/cplay-ng \
       --prefix PATH : ${
         lib.makeBinPath [
-          mpv
+          mpv-unwrapped
           pulseaudio
         ]
       }
