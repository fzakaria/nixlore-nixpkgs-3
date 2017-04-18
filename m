From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slock: add configFile support
Date: Tue, 18 Apr 2017 10:24:40 +0000
Message-ID: <24994.patch.224f4da5f9d3@nixpkgs.nixlore.dev>
In-Reply-To: <24994@nixpkgs.nixlore.dev>
References: <24994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24994/commits/224f4da5f9d33fc6471f571308b81054a138f10f
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/slock/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 2f20943981a5..068dd9dda951 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, xproto, libX11, libXext, libXrandr }:
-stdenv.mkDerivation rec {
+{ stdenv, fetchurl, xproto, libX11, libXext, libXrandr, conf ? null }:
+with stdenv.lib; stdenv.mkDerivation rec {
   name = "slock-1.4";
   src = fetchurl {
     url = "http://dl.suckless.org/tools/${name}.tar.gz";
@@ -7,6 +7,8 @@ stdenv.mkDerivation rec {
   };
   buildInputs = [ xproto libX11 libXext libXrandr ];
   installFlags = "DESTDIR=\${out} PREFIX=";
+  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
+  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
   meta = with stdenv.lib; {
     homepage = http://tools.suckless.org/slock;
     description = "Simple X display locker";
