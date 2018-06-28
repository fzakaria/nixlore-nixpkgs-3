From: "Andy Dirnberger" <andy@dirnberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: 3.7.0rc1 -> 3.7.0
Date: Thu, 28 Jun 2018 05:12:01 +0000
Message-ID: <42707.patch.882dea8638aa@nixpkgs.nixlore.dev>
In-Reply-To: <42707@nixpkgs.nixlore.dev>
References: <42707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42707/commits/882dea8638aa39658fb14c255b3a4f1f1758154e
X-GitHub-Login: dirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/3.7/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
index aae1041a224a..cab011b1c4c9 100644
--- a/pkgs/development/interpreters/python/cpython/3.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.7/default.nix
@@ -28,7 +28,7 @@ with stdenv.lib;
 let
   majorVersion = "3.7";
   minorVersion = "0";
-  minorVersionSuffix = "rc1";
+  minorVersionSuffix = "";
   pythonVersion = majorVersion;
   version = "${majorVersion}.${minorVersion}${minorVersionSuffix}";
   libPrefix = "python${majorVersion}";
@@ -48,7 +48,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.python.org/ftp/python/${majorVersion}.${minorVersion}/Python-${version}.tar.xz";
-    sha256 = "1dqb1in7xlvq7959pvvxpm50nz5jk7ifxza2x4hfvqr31jvbkky9";
+    sha256 = "0382996d1ee6aafe59763426cf0139ffebe36984474d0ec4126dd1c40a8b3549";
   };
 
   NIX_LDFLAGS = optionalString stdenv.isLinux "-lgcc_s";
