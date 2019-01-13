From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.6.2 -> 0.6.3
Date: Sun, 13 Jan 2019 18:36:21 +0000
Message-ID: <53732.c453854304@nixpkgs.nixlore.dev>
In-Reply-To: <53732@nixpkgs.nixlore.dev>
References: <53732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53732#issuecomment-453854304
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since github screwed up the range-diff, here's v1 -> v2

```diff
1:  114dd7ab3e0 ! 1:  e767a781d7b clightning: 0.6.2 -> 0.6.3
@@ -58,31 +58,43 @@
 @@
  { stdenv, python3, pkgconfig, which, libtool, autoconf, automake,
 -  autogen, sqlite, gmp, zlib, fetchFromGitHub, fetchpatch }:
-+  autogen, sqlite, gmp, zlib, fetchFromGitHub, git }:
++  autogen, sqlite, gmp, zlib, fetchzip }:
  
  with stdenv.lib;
  stdenv.mkDerivation rec {
    name = "clightning-${version}";
 -  version = "0.6.2";
-+  version = "0.6.3";
- 
-   src = fetchFromGitHub {
-     fetchSubmodules = true;
-     owner = "ElementsProject";
-     repo = "lightning";
-     rev = "v${version}";
+-
+-  src = fetchFromGitHub {
+-    fetchSubmodules = true;
+-    owner = "ElementsProject";
+-    repo = "lightning";
+-    rev = "v${version}";
 -    sha256 = "18yns0yyf7kc4p4n1crxdqh37j9faxkx216nh2ip7cxj4x8bf9gx";
-+    sha256 = "1c50z7f75m55mjcy6j9wwsv8s4mdmjxlzyal7zqx0a6yaqmq5ccz";
++  version = "0.6.3";
++
++  src = fetchzip {
++    #
++    # NOTE 0.6.3 release zip was bugged, this zip is a fix provided by the team
++    # https://github.com/ElementsProject/lightning/issues/2254#issuecomment-453791475
++    #
++    # replace url with:
++    #   https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip
++    # for future relases
++    #
++    url = "https://github.com/ElementsProject/lightning/files/2752675/clightning-v0.6.3.zip";
++    sha256 = "0k5pwimwn69pcakiq4a7qnjyf4i8w1jlacwrjazm1sfivr6nfiv6";
    };
  
    enableParallelBuilding = true;
- 
--  nativeBuildInputs = [ autoconf autogen automake libtool pkgconfig which ];
-+  nativeBuildInputs = [ git autoconf autogen automake libtool pkgconfig which ];
+@@
+   nativeBuildInputs = [ autoconf autogen automake libtool pkgconfig which ];
    buildInputs = [ sqlite gmp zlib python3 ];
  
-   makeFlags = [ "prefix=$(out)" ];
-@@
+-  makeFlags = [ "prefix=$(out)" ];
++  makeFlags = [ "prefix=$(out) VERSION=v${version}" ];
+ 
+   configurePhase = ''
      ./configure --prefix=$out --disable-developer --disable-valgrind
    '';
  
```
