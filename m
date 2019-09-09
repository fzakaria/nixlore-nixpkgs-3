From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk8: replacing jre symlinking with copy
Date: Mon, 09 Sep 2019 21:28:01 +0000
Message-ID: <68382.patch.094f4c1c34da@nixpkgs.nixlore.dev>
In-Reply-To: <68382@nixpkgs.nixlore.dev>
References: <68382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68382/commits/094f4c1c34da12c2ff2b73f96db7408583706fb0
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For space optimization reasons, the JRE was linked into the JDK from a
separate output. While this saves some space, it breaks certain
assumptions made in some software, expecting the JRE to reside within
the JDK tree and to be able to reach JDK libraries by traversing
up the folders and similar.

This approach should reduce the need for workarounds in jvm based
builds and other issues at the cost of some storage space.

JDK colosure size delta: +24%
JRE colosure size delta: +4% (this is likely for other reasons)

This addresses https://github.com/NixOS/nixpkgs/issues/37364
and might also supersede https://github.com/NixOS/nixpkgs/pull/68370

I tested this building jogl (removing the workaround) and hadoop.
---
 pkgs/development/compilers/openjdk/8.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index e764e9c62cb8..b71c99a73e20 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -187,10 +187,9 @@ let
         rm $out/lib/openjdk/bin/{policytool,appletviewer}
       ''}
 
-      # Move the JRE to a separate output
+      # Additionally copy the JRE to a separate output
       mkdir -p $jre/lib/openjdk
-      mv $out/lib/openjdk/jre $jre/lib/openjdk/jre
-      ln -s $jre/lib/openjdk/jre $out/lib/openjdk/jre
+      cp -r $out/lib/openjdk/jre $jre/lib/openjdk/jre
 
       # Setup fallback fonts
       ${lib.optionalString (!headless) ''
