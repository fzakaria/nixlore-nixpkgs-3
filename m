From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] glibc: fixing the glibcLocales build
Date: Sun, 17 Feb 2013 22:56:51 +0000
Message-ID: <321.patch.93a7450c6a39@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/93a7450c6a3987cee67a28efc3e1e51318a8d166
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was stopping hydra from evaluating further, I think. I broke it
in my previous commit.
---
 pkgs/development/libraries/glibc/2.13/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/2.13/common.nix b/pkgs/development/libraries/glibc/2.13/common.nix
index 5db9e08e3f92..6e409158f0b8 100644
--- a/pkgs/development/libraries/glibc/2.13/common.nix
+++ b/pkgs/development/libraries/glibc/2.13/common.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation ({
     (if profilingLibraries
      then "--enable-profile"
      else "--disable-profile")
-  ] ++ stdenv.lib.optionals (cross == null) [
+  ] ++ stdenv.lib.optionals (cross == null && kernelHeaders != null) [
     "--enable-kernel=${kernelHeaders.versionForGlibc}"
   ] ++ stdenv.lib.optionals (cross != null) [
     (if cross.withTLS then "--with-tls" else "--without-tls")
