From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sup: use libiconvOrEmpty instead of plain old libiconv
Date: Tue, 11 Jun 2013 04:04:14 +0000
Message-ID: <610.patch.6f50a9d4f07d@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610/commits/6f50a9d4f07da9206de255975b969506bcaf2962
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/sup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/sup/default.nix b/pkgs/applications/networking/mailreaders/sup/default.nix
index 05313a348344..163a32bfa88a 100644
--- a/pkgs/applications/networking/mailreaders/sup/default.nix
+++ b/pkgs/applications/networking/mailreaders/sup/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, ruby, rake, rubygems, makeWrapper, ncursesw_sup
-, xapian_full_alaveteli, gpgme, libiconv }:
+, xapian_full_alaveteli, gpgme, libiconvOrEmpty }:
 
 stdenv.mkDerivation {
   name = "sup-d21f027afcd6a4031de9619acd8dacbd2f2f4fd4";
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   buildInputs =
     [ ruby rake rubygems makeWrapper gpgme ncursesw_sup xapian_full_alaveteli
-      libiconv ];
+      libiconvOrEmpty ];
 
   buildPhase = "rake gem";
 
