From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 02:44:41 +0000
Message-ID: <35705.patch.b8896647b573@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705/commits/b8896647b573332629881718dd2e3aa0fb2f6c9f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool --version` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load --version` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump --version` and found version 1.14.1
- found 1.14.1 with grep in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1
- found 1.14.1 in filename of file in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1

cc "@vrthra"
---
 pkgs/development/libraries/gdbm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
index 310aaa430daf..3fd0bb082440 100644
--- a/pkgs/development/libraries/gdbm/default.nix
+++ b/pkgs/development/libraries/gdbm/default.nix
@@ -1,11 +1,11 @@
 { stdenv, lib, buildPlatform, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "gdbm-1.14";
+  name = "gdbm-1.14.1";
 
   src = fetchurl {
     url = "mirror://gnu/gdbm/${name}.tar.gz";
-    sha256 = "02dakgrq93xwgln8qfv3vs5jyz5yvds5nyzkx6rhg9v585x478dd";
+    sha256 = "0pxwz3jlwvglq2mrbxvrjgr8pa0aj73p3v9sxmdlj570zw0gzknd";
   };
 
   doCheck = true; # not cross;
