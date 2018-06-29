From: "Andy Dirnberger" <andy@dirnberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python36: 3.6.5 -> 3.6.6
Date: Fri, 29 Jun 2018 15:05:24 +0000
Message-ID: <42776.patch.11f4fe08ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <42776@nixpkgs.nixlore.dev>
References: <42776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42776/commits/11f4fe08ed7bb9a96e5b2b27ba5a952616442d6c
X-GitHub-Login: dirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/3.6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index fc68aae1c045..e090b316034c 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -27,7 +27,7 @@ with stdenv.lib;
 
 let
   majorVersion = "3.6";
-  minorVersion = "5";
+  minorVersion = "6";
   minorVersionSuffix = "";
   pythonVersion = majorVersion;
   version = "${majorVersion}.${minorVersion}${minorVersionSuffix}";
@@ -53,7 +53,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.python.org/ftp/python/${majorVersion}.${minorVersion}/Python-${version}.tar.xz";
-    sha256 = "19l7inxm056jjw33zz97z0m02hsi7jnnx5kyb76abj5ml4xhad7l";
+    sha256 = "d79bc15d456e73a3173a2938f18a17e5149c850ebdedf84a78067f501ee6e16f";
   };
 
   NIX_LDFLAGS = optionalString stdenv.isLinux "-lgcc_s";
