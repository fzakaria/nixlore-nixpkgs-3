From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apache-kafka: 0.8.2.1 -> 0.9.0.1
Date: Sat, 28 May 2016 17:51:46 +0000
Message-ID: <15789.patch.ca4e52d62a57@nixpkgs.nixlore.dev>
In-Reply-To: <15789@nixpkgs.nixlore.dev>
References: <15789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15789/commits/ca4e52d62a577bc195a3133fb4741376e84b2f65
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bada3043939a9901500c65abc9424e1ffe2310ae)
---
 pkgs/servers/apache-kafka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 06f8c5130633..f1cce14c801b 100755
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchurl, jre, makeWrapper, bash }:
 
 let
-  kafkaVersion = "0.8.2.1";
-  scalaVersion = "2.10";
+  kafkaVersion = "0.9.0.1";
+  scalaVersion = "2.11";
 
 in
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://apache/kafka/${kafkaVersion}/kafka_${version}.tgz";
-    sha256 = "1klri23fjxbzv7rmi05vcqqfpy7dzi1spn2084y1dxsi1ypfkvc9";
+    sha256 = "0ykcjv5dz9i5bws9my2d60pww1g9v2p2nqr67h0i2xrjm7az8a6v";
   };
 
   buildInputs = [ jre makeWrapper bash ];
