From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duc: 1.3.3 -> 1.4.1
Date: Sun, 05 Jun 2016 14:32:37 +0000
Message-ID: <15999.patch.5016ad645ff7@nixpkgs.nixlore.dev>
In-Reply-To: <15999@nixpkgs.nixlore.dev>
References: <15999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15999/commits/5016ad645ff77b21e4fa0c18cde7fa1006cf3c77
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/duc/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/duc/default.nix b/pkgs/tools/misc/duc/default.nix
index e113bd86bac3..ba1abb7c86df 100644
--- a/pkgs/tools/misc/duc/default.nix
+++ b/pkgs/tools/misc/duc/default.nix
@@ -1,15 +1,17 @@
-{ stdenv, fetchurl, pkgconfig, tokyocabinet, cairo, pango, ncurses }:
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, tokyocabinet, cairo, pango, ncurses }:
 
 stdenv.mkDerivation rec {
   name = "duc-${version}";
-  version = "1.3.3";
+  version = "1.4.1";
 
-  src = fetchurl {
-    url = "http://duc.zevv.nl/release/${name}.tar.gz";
-    sha256 = "09mp8cq6s43sfhvms4mwhx3lw51vkaxgg34fbfbimafyjh4jdx3k";
+  src = fetchFromGitHub {
+    owner = "zevv";
+    repo = "duc";
+    rev = "${version}";
+    sha256 = "0rnar2zacsb9rvdmp1a62xixhy69s5vh0nwgrklqxhb19qkzhdp7";
   };
 
-  buildInputs = [ pkgconfig tokyocabinet cairo pango ncurses ];
+  buildInputs = [ autoreconfHook pkgconfig tokyocabinet cairo pango ncurses ];
 
   meta = with stdenv.lib; {
     homepage = http://duc.zevv.nl/;
