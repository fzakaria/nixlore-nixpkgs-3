From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notmuch: upgrade to gmime3
Date: Thu, 31 Aug 2017 15:21:52 +0000
Message-ID: <28796.patch.0e96744d61c1@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796/commits/0e96744d61c1503f6dbdc89798a59fb1a4bac787
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index d9af01bdad41..d51488725ce8 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -1,6 +1,6 @@
 { fetchurl, stdenv, fixDarwinDylibNames, gdb
 , pkgconfig, gnupg
-, xapian, gmime, talloc, zlib
+, xapian, gmime3, talloc, zlib, glib
 , doxygen, perl
 , pythonPackages
 , bash-completion
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     pkgconfig gnupg # undefined dependencies
-    xapian gmime talloc zlib  # dependencies described in INSTALL
+    xapian gmime3 glib talloc zlib  # dependencies described in INSTALL
     doxygen perl  # (optional) api docs
     pythonPackages.sphinx pythonPackages.python  # (optional) documentation -> doc/INSTALL
     bash-completion  # (optional) dependency to install bash completion
