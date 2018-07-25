From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] httperf: 0.9.1 fix pname
Date: Wed, 25 Jul 2018 16:06:29 +0000
Message-ID: <44095.patch.115a5ad88bf2@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095/commits/115a5ad88bf260089179b16a9c3585ad976e32a2
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httperf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/httperf/default.nix b/pkgs/tools/networking/httperf/default.nix
index e2e085c678cf..fa8bbb91c5be 100644
--- a/pkgs/tools/networking/httperf/default.nix
+++ b/pkgs/tools/networking/httperf/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, autoreconfHook, openssl }:
 
 stdenv.mkDerivation rec {
-  baseName = "httperf";
-  name = "${baseName}-${version}";
+  pname = "httperf";
+  name = "${pname}-${version}";
   version = "0.9.1";
 
   src = fetchFromGitHub {
-    repo = "httperf";
-    owner = "httperf";
+    repo = pname;
+    owner = pname;
     rev = "3209c7f9b15069d4b79079e03bafba5b444569ff";
     sha256 = "0p48z9bcpdjq3nsarl26f0xbxmqgw42k5qmfy8wv5bcrz6b3na42";
   };
