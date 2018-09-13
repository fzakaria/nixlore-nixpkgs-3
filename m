From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Wrap Nix to add Git as runtime dependency, resolves #46603
Date: Thu, 13 Sep 2018 13:16:26 +0000
Message-ID: <46604.patch.5258c7cb6e60@nixpkgs.nixlore.dev>
In-Reply-To: <46604@nixpkgs.nixlore.dev>
References: <46604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46604/commits/5258c7cb6e6054ef813f9dc702387bfe0480c69f
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 7d78fef39742..8944e9c798fb 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchFromGitHub, fetchpatch, perl, curl, bzip2, sqlite, openssl ? null, xz
-, pkgconfig, boehmgc, perlPackages, libsodium, brotli, boost
+, pkgconfig, boehmgc, perlPackages, libsodium, brotli, boost, git
 , autoreconfHook, autoconf-archive, bison, flex, libxml2, libxslt, docbook5, docbook_xsl_ns
 , busybox-sandbox-shell
 , storeDir ? "/nix/store"
@@ -24,7 +24,7 @@ let
     outputs = [ "out" "dev" "man" "doc" ];
 
     nativeBuildInputs =
-      [ pkgconfig ]
+      [ makeWrapper pkgconfig ]
       ++ lib.optionals (!is20) [ curl perl ]
       ++ lib.optionals fromGit [ autoreconfHook autoconf-archive bison flex libxml2 libxslt docbook5 docbook_xsl_ns ];
 
@@ -82,6 +82,12 @@ let
     installFlags = "sysconfdir=$(out)/etc";
 
     doInstallCheck = true; # not cross
+    
+    postFixup = ''
+      for f in $out/bin/*; do
+        wrapProgram $f --prefix PATH : ${lib.makeBinPath [ git ]}
+      done
+    '';
 
     # socket path becomes too long otherwise
     preInstallCheck = lib.optional stdenv.isDarwin ''
