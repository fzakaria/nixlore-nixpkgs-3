From: "third3ye" <tredje0ye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Application.ini does not refer correctly
Date: Mon, 16 Jun 2014 02:51:26 +0000
Message-ID: <2959.patch.727dd7a890eb@nixpkgs.nixlore.dev>
In-Reply-To: <2959@nixpkgs.nixlore.dev>
References: <2959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2959/commits/727dd7a890ebd677351837bd7cd6b36ecc284d97
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed "version" to "17.0.11", added "esr" to the tarball download URL. This way Application.ini points to the correct path ("$out/lib/thunderbird-17.0.11/").
---
 .../networking/mailreaders/thunderbird/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 3a8dab10ff28..63209883c358 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -12,13 +12,13 @@
   enableOfficialBranding ? false
 }:
 
-let version = "17.0.11esr"; in
+let version = "17.0.11"; in
 
 stdenv.mkDerivation {
-  name = "thunderbird-${version}";
+  name = "thunderbird-${version}esr";
 
   src = fetchurl {
-    url = "ftp://ftp.mozilla.org/pub/thunderbird/releases/${version}/source/thunderbird-${version}.source.tar.bz2";
+    url = "ftp://ftp.mozilla.org/pub/thunderbird/releases/${version}/source/thunderbird-${version}esr.source.tar.bz2";
     sha256 = "1m2lph8x82kgxqzlyaxr1l1x7s4qnqfzfnqck4b777914mrv1mdp";
   };
 
