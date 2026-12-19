From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] samplv1: fix LV2 plugin installation path
Date: Sat, 19 Dec 2026 11:39:19 +0000
Message-ID: <604615.patch.1d5fa02be1f6@nixpkgs.nixlore.dev>
In-Reply-To: <604615@nixpkgs.nixlore.dev>
References: <604615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604615/commits/1d5fa02be1f6dc60ac5023f77d4d1fcf12550fa9
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samplv1/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/samplv1/package.nix b/pkgs/by-name/sa/samplv1/package.nix
index 592e973a5e1f..45eacb64b8ee 100644
--- a/pkgs/by-name/sa/samplv1/package.nix
+++ b/pkgs/by-name/sa/samplv1/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtsvg
   ];
 
+  propagatedUserEnvPkgs = [ lv2 ];
+
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib") ];
+
   meta = {
     description = "Old-school all-digital polyphonic sampler synthesizer with stereo fx";
     mainProgram = "samplv1_jack";
