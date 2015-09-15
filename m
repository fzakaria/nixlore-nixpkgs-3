From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: fixup script paths
Date: Tue, 15 Sep 2015 01:44:11 +0000
Message-ID: <9866.patch.ad3193e59a41@nixpkgs.nixlore.dev>
In-Reply-To: <9866@nixpkgs.nixlore.dev>
References: <9866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9866/commits/ad3193e59a41bb8bce74b98a69c91b42f44c7d14
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/byobu/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
index ca9a9453dbfc..4491905de4fc 100644
--- a/pkgs/tools/misc/byobu/default.nix
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses }:
+{ stdenv, fetchurl, ncurses, python, perl }:
 
 stdenv.mkDerivation rec {
   name = "byobu-5.87";
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  buildInputs = [ python perl ];
+
   meta = {
     homepage = https://launchpad.net/byobu/;
     description = "Text-based window manager and terminal multiplexer";
