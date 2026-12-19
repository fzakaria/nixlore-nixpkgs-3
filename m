From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] samplv1: fix LV2 plugin installation path
Date: Sat, 19 Dec 2026 11:39:19 +0000
Message-ID: <604615.patch.b13288f6f1ec@nixpkgs.nixlore.dev>
In-Reply-To: <604615@nixpkgs.nixlore.dev>
References: <604615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604615/commits/b13288f6f1ec20583166929e7a4c2d23a9e13ffd
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samplv1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/samplv1/package.nix b/pkgs/by-name/sa/samplv1/package.nix
index 592e973a5e1f..25bb31f9d738 100644
--- a/pkgs/by-name/sa/samplv1/package.nix
+++ b/pkgs/by-name/sa/samplv1/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtsvg
   ];
 
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib") ];
+
   meta = {
     description = "Old-school all-digital polyphonic sampler synthesizer with stereo fx";
     mainProgram = "samplv1_jack";
