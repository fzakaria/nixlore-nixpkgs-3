From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosquitto: 1.4.5 -> 1.5
Date: Thu, 12 Jul 2018 13:36:14 +0000
Message-ID: <43414.patch.b3a4258d9602@nixpkgs.nixlore.dev>
In-Reply-To: <43414@nixpkgs.nixlore.dev>
References: <43414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43414/commits/b3a4258d960275faa0fbe4708d05e26c67edbf9d
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brice Waegeneire <brice.wge@gmail.com>
---
 pkgs/servers/mqtt/mosquitto/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index bce69370d2bd..0fa368c48116 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mosquitto";
-  version = "1.4.15";
+  version = "1.5";
 
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "http://mosquitto.org/files/source/mosquitto-${version}.tar.gz";
-    sha256 = "10wsm1n4y61nz45zwk4zjhvrfd86r2cq33370m5wjkivb8j3wfvx";
+    url = "https://mosquitto.org/files/source/mosquitto-${version}.tar.gz";
+    sha256 = "08bf939pf4pq4x4y73q5xagj6igfa2vdyyxnhbjnywvcj1m61jc0";
   };
 
   buildInputs = [ openssl libuuid libwebsockets c-ares libuv ]
