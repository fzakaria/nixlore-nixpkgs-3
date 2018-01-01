From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jemalloc: disable transparent huge pages by default on ARMv6/7
Date: Mon, 01 Jan 2018 02:12:30 +0000
Message-ID: <33260.patch.275fa4162c68@nixpkgs.nixlore.dev>
In-Reply-To: <33260@nixpkgs.nixlore.dev>
References: <33260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33260/commits/275fa4162c68ea51938bb9e92e073015bbe19fe9
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default NixOS kernels for ARMv7 (and probably ARMv6) do not have support
for transparent huge pages, but jemalloc is unable to detect this. This is a
known bug and the current solution is to pass --disable-thp to ./configure.
---
 pkgs/development/libraries/jemalloc/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 8c8c181409d4..ebe9ce46f9ab 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl,
+  # jemalloc is unable to correctly detect transparent hugepage support on
+  # ARM (https://github.com/jemalloc/jemalloc/issues/526), and the default
+  # kernel ARMv6/7 kernel does not enable it, so we explicitly disable support
+  thpSupport ? !stdenv.isArm }:
 
 stdenv.mkDerivation rec {
   name = "jemalloc-${version}";
@@ -12,7 +16,8 @@ stdenv.mkDerivation rec {
   # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
   # then stops downstream builds (mariadb in particular) from detecting it. This
   # option should remove the prefix and give us a working jemalloc.
-  configureFlags = stdenv.lib.optional stdenv.isDarwin "--with-jemalloc-prefix=";
+  configureFlags = stdenv.lib.optional stdenv.isDarwin "--with-jemalloc-prefix="
+                   ++ stdenv.lib.optional (!thpSupport) "--disable-thp";
 
   doCheck = true;
 
