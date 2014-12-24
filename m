From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] style changes + license + platform for rawdog
Date: Wed, 24 Dec 2014 03:32:43 +0000
Message-ID: <5460.patch.10ddeea0c658@nixpkgs.nixlore.dev>
In-Reply-To: <5460@nixpkgs.nixlore.dev>
References: <5460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5460/commits/10ddeea0c658506f6ac91656e2e0fb73fb4c1b77
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/rawdog/default.nix         | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/rawdog/default.nix b/pkgs/applications/networking/feedreaders/rawdog/default.nix
index a59ca9e121f2..8861e5e95b5f 100644
--- a/pkgs/applications/networking/feedreaders/rawdog/default.nix
+++ b/pkgs/applications/networking/feedreaders/rawdog/default.nix
@@ -1,16 +1,19 @@
 { stdenv, fetchurl, pythonPackages }:
 
 pythonPackages.buildPythonPackage rec {
-  name = "rawdog";
+  name = "rawdog-2.20";
+
   src = fetchurl {
-    url = "http://offog.org/files/rawdog-2.20.tar.gz";
+    url = "http://offog.org/files/${name}.tar.gz";
     sha256 = "0a63b26cc111b0deca441f498177b49be0330760c5c0e24584cdb9ba1e7fd5a6";
   };
 
-   propagatedBuildInputs = with pythonPackages; [ feedparser ];
+  propagatedBuildInputs = with pythonPackages; [ feedparser ];
   
   meta = {
     homepage = "http://offog.org/code/rawdog/";
-    description = "rawdog is an RSS Aggregator Without Delusions Of Grandeur.";
+    description = "an RSS Aggregator Without Delusions Of Grandeur.";
+    license = stdenv.lib.licenses.gpl2;
+    platform = stdenv.lib.platforms.unix;
   };
 }
