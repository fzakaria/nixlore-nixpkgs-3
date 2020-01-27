From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] telegraf: reference nixosTests
Date: Mon, 27 Jan 2020 11:55:33 +0000
Message-ID: <78601.patch.0218f30af58b@nixpkgs.nixlore.dev>
In-Reply-To: <78601@nixpkgs.nixlore.dev>
References: <78601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78601/commits/0218f30af58b9081f477504edd2b3ae19d3da9b5
X-GitHub-Login: foxit64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/telegraf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
index a9ba699f8584..35bf759af8e5 100644
--- a/pkgs/servers/monitoring/telegraf/default.nix
+++ b/pkgs/servers/monitoring/telegraf/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoPackage, fetchFromGitHub, nixosTests }:
 
 buildGoPackage rec {
   pname = "telegraf";
@@ -21,6 +21,8 @@ buildGoPackage rec {
     -w -s -X main.version=${version}
   '' ];
 
+  passthru.tests = { inherit (nixosTests) telegraf; };
+
   goDeps = ./deps.nix;
 
   meta = with lib; {
