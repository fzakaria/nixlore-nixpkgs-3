From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: use host derivation to run binary when cross compiling
Date: Tue, 13 Aug 2019 17:08:00 +0000
Message-ID: <66573.patch.f07d2def43ae@nixpkgs.nixlore.dev>
In-Reply-To: <66573@nixpkgs.nixlore.dev>
References: <66573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66573/commits/f07d2def43ae6d1db2fabd9fda75f9168ba30b43
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index b74b2fc43f30..44d39d5337e0 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, ncurses, pcre }:
+{ stdenv, fetchurl, ncurses, pcre
+, buildPackages }:
 
 let
   version = "5.7.1";
@@ -61,7 +62,11 @@ else
   fi
 fi
 EOF
-    $out/bin/zsh -c "zcompile $out/etc/zprofile"
+    ${if (stdenv.hostPlatform != stdenv.buildPlatform) then ''
+      ${buildPackages.zsh}/bin/zsh -c "zcompile $out/etc/zprofile"
+    '' else ''
+      $out/bin/zsh -c "zcompile $out/etc/zprofile"
+    ''}
     mv $out/etc/zprofile $out/etc/zprofile_zwc_is_used
   '';
   # XXX: patch zsh to take zwc if newer _or equal_
