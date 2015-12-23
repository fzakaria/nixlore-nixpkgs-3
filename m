From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clawsMail: 3.13.0 -> 3.13.1 (CVE-2015-8614)
Date: Wed, 23 Dec 2015 17:35:50 +0000
Message-ID: <11910.patch.f7ee1e6d8418@nixpkgs.nixlore.dev>
In-Reply-To: <11910@nixpkgs.nixlore.dev>
References: <11910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11910/commits/f7ee1e6d8418da6e796cc60bfcdd843505226042
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a remotely triggerable buffer overflow.

http://www.thewildbeast.co.uk/claws-mail/bugzilla/show_bug.cgi?id=3557
---
 .../networking/mailreaders/claws-mail/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index bbe3c6b44274..5b3eb2326c5a 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -30,7 +30,7 @@
 
 with stdenv.lib;
 
-let version = "3.13.0"; in
+let version = "3.13.1"; in
 
 stdenv.mkDerivation {
   name = "claws-mail-${version}";
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://www.claws-mail.org/download.php?file=releases/claws-mail-${version}.tar.xz";
-    sha256 = "0fpr9gdgrs5yggm61a6135ca06x0cflddsh8dwfqmpb3dj07cl1n";
+    sha256 = "049av7r0xhjjjm1p93l2ns3xisvn125v3ncqar23cqjzgcichg5d";
   };
 
   patches = [ ./mime.patch ];
