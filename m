From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sent: optional `patches` argument
Date: Mon, 04 Apr 2016 00:37:14 +0000
Message-ID: <14432.patch.e39f072ce3db@nixpkgs.nixlore.dev>
In-Reply-To: <14432@nixpkgs.nixlore.dev>
References: <14432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14432/commits/e39f072ce3db17b4a6b19523d56f54d19bc2b98c
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sent (like most suckless tools) is configured by recompiling with some
header changes. This eases the configuration.
---
 pkgs/applications/misc/sent/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sent/default.nix b/pkgs/applications/misc/sent/default.nix
index 9e07c0dd4c88..c6430af55608 100644
--- a/pkgs/applications/misc/sent/default.nix
+++ b/pkgs/applications/misc/sent/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, libpng, libX11, libXft }:
+{ stdenv, fetchurl, libpng, libX11, libXft
+, patches ? [] }:
 
 stdenv.mkDerivation rec {
   name = "sent-0.2";
@@ -10,6 +11,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libpng libX11 libXft ];
 
+  inherit patches;
+
   installFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
