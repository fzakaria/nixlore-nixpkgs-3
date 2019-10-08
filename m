From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-appservice-slack: nixpkgs-fmt
Date: Tue, 08 Oct 2019 15:05:46 +0000
Message-ID: <70753.patch.0edddb8e1177@nixpkgs.nixlore.dev>
In-Reply-To: <70753@nixpkgs.nixlore.dev>
References: <70753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70753/commits/0edddb8e11770e83903bfd9756c80091e75c9200
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-appservice-slack/default.nix             | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index dfc7e7c6a890..f4b89981d694 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -1,24 +1,25 @@
-{ pkgs, nodejs, stdenv, lib, ...}:
+{ pkgs, nodejs, stdenv, lib, ... }:
 
 let
 
-  packageName = with lib; concatStrings (map (entry: (concatStrings (mapAttrsToList (key: value: "${key}-${value}") entry))) (importJSON ./package.json)) ;
+  packageName = with lib; concatStrings (map (entry: (concatStrings (mapAttrsToList (key: value: "${key}-${value}") entry))) (importJSON ./package.json));
 
   nodePackages = import ./node-composition.nix {
     inherit pkgs nodejs;
     inherit (stdenv.hostPlatform) system;
   };
-in nodePackages."${packageName}".override {
+in
+nodePackages."${packageName}".override {
   nativeBuildInputs = [ pkgs.makeWrapper ];
 
   postInstall = ''
-      makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" \
-      --add-flags "$out/lib/node_modules/matrix-appservice-slack/lib/app.js"
+    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" \
+    --add-flags "$out/lib/node_modules/matrix-appservice-slack/lib/app.js"
   '';
 
   meta = with lib; {
     description = "A Matrix <--> Slack bridge";
     maintainers = with maintainers; [ kampka ];
-	license = licenses.asl20;
+    license = licenses.asl20;
   };
 }
