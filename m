From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "unixtools: link instead of copying"
Date: Tue, 17 Jul 2018 17:33:07 +0000
Message-ID: <43683.patch.1af33e1aea62@nixpkgs.nixlore.dev>
In-Reply-To: <43683@nixpkgs.nixlore.dev>
References: <43683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43683/commits/1af33e1aea62db65447c9b1c077ad1d26717564b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f1a14f98446c0d65152542eb1196c4112cce843a.
---
 pkgs/top-level/unix-tools.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index 52c3de3166ff..3f8fdf7d8883 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -22,19 +22,16 @@ let
     in runCommand "${cmd}-${version}" {
       meta.platforms = map (n: { kernel.name = n; }) (attrNames providers);
       passthru = { inherit provider; };
-      preferLocalBuild = true;
     } ''
-      if ! [ -x ${bin} ]; then
-        echo Cannot find command ${cmd}
+      if ! [ -x "${bin}" ]; then
+        echo "Cannot find command ${cmd}"
         exit 1
       fi
 
-      mkdir -p $out/bin
-      ln -s ${bin} $out/bin/${cmd}
+      install -D "${bin}" "$out/bin/${cmd}"
 
-      if [ -f ${manpage} ]; then
-        mkdir -p $out/share/man/man1
-        ln -s ${manpage} $out/share/man/man1/${cmd}.1.gz
+      if [ -f "${manpage}" ]; then
+        install -D "${manpage}" $out/share/man/man1/${cmd}.1.gz
       fi
     '';
 
