From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] asciidoctor: address review comments
Date: Thu, 04 Jul 2019 12:21:39 +0000
Message-ID: <64298.patch.855936370c2d@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298/commits/855936370c2d44d966c0d1248dff97096cd9be31
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/asciidoctor/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
index 1a34aa78f6d4..0704600916aa 100644
--- a/pkgs/tools/typesetting/asciidoctor/default.nix
+++ b/pkgs/tools/typesetting/asciidoctor/default.nix
@@ -1,4 +1,4 @@
-{ lib, bundlerApp, mkShell, bundix, defaultGemConfig }:
+{ lib, bundlerApp, mkShell, bundix }:
 
 let app = bundlerApp {
     pname = "asciidoctor";
@@ -20,10 +20,9 @@ let app = bundlerApp {
     };
   };
 
+  # Can't be defined directly in the passthru, since app.gems isn't defined at that point.
   shell = mkShell { 
-    buildInputs = 
-      app.gems.mathematical.buildInputs ++ 
-      app.gems.nokogiri.buildInputs ++ 
-      [ bundix ]; 
+    inputsFrom = lib.mapAttrs app.gems;
+    buildInputs = [ bundix ]; 
   };
 in app.overrideAttrs (attrs: { passthru = attrs.passthru // { updateShell = shell; }; })
