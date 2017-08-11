From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nginx: add patch to fix CVE-2017-7529
Date: Fri, 11 Aug 2017 13:33:30 +0000
Message-ID: <28153.patch.911d8e7fdc3e@nixpkgs.nixlore.dev>
In-Reply-To: <28153@nixpkgs.nixlore.dev>
References: <28153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28153/commits/911d8e7fdc3eb3b6043c1a822f34af98b9d9f024
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index dfde20452723..ec4f09d813ae 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchFromGitHub, openssl, zlib, pcre, libxml2, libxslt, expat
-, gd, geoip
+, gd, geoip, fetchpatch
 , withStream ? false
 , modules ? []
 , hardening ? true
@@ -16,6 +16,13 @@ stdenv.mkDerivation {
     inherit sha256;
   };
 
+  patches = [
+    (fetchpatch {
+      # CVE-2017-7529
+      url = "http://hg.nginx.org/nginx/raw-rev/1adc6b0d5eaa";
+      sha256 = "1iyxk2l2xg2wx2pzqsgyy3baik0b0g275j80hdxa3c6i06vcs4c3";
+    })
+  ];
 
   buildInputs =
     [ openssl zlib pcre libxml2 libxslt gd geoip ]
