From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utillinux: set default wordlist for look
Date: Thu, 01 Feb 2018 09:37:54 +0000
Message-ID: <34486.patch.ca31ed4161e9@nixpkgs.nixlore.dev>
In-Reply-To: <34486@nixpkgs.nixlore.dev>
References: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486/commits/ca31ed4161e9e0737375148963318d79e22b9846
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a wrapper for `look` because it uses the environment variable
'WORDLIST', with a fallback to `/usr/share/dict/words` when looking for a dictionary.
---
 pkgs/os-specific/linux/util-linux/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index e8a2b3428496..9fa857ac28d8 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, pkgconfig, zlib, fetchpatch, shadow
-, ncurses ? null, perl ? null, pam, systemd, minimal ? false }:
+, ncurses ? null, perl ? null, pam, systemd, minimal ? false
+, scowl, makeWrapper }:
 
 let
   version = lib.concatStringsSep "." ([ majorVersion ]
@@ -53,13 +54,15 @@ in stdenv.mkDerivation rec {
 
   makeFlags = "usrbin_execdir=$(bin)/bin usrsbin_execdir=$(bin)/sbin";
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig makeWrapper ];
   buildInputs =
     [ zlib pam ]
     ++ lib.filter (p: p != null) [ ncurses systemd perl ];
 
   postInstall = ''
     rm "$bin/bin/su" # su should be supplied by the su package (shadow)
+    wrapProgram $bin/bin/look \
+      --set "WORDLIST" "${scowl}/share/dict/words.txt"
   '' + lib.optionalString minimal ''
     rm -rf $out/share/{locale,doc,bash-completion}
   '';
