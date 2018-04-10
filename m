From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/61] nixos/tests: wibble for postgis tests [NFC]
Date: Tue, 10 Apr 2018 18:24:15 +0000
Message-ID: <38698.patch.c0a7848f01f8@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/c0a7848f01f84a16eb41e3ac4b3bf8c75c81d185
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/postgis.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
index a7c93baa52ca..79dfcaf427ea 100644
--- a/nixos/tests/postgis.nix
+++ b/nixos/tests/postgis.nix
@@ -11,7 +11,6 @@ import ./make-test.nix ({ pkgs, ...} : {
       {
         services.postgresql = {
           enable = true;
-          packages = pkgs.postgresqlPackages;
           plugins = p: with p; [ postgis ];
         };
       };
