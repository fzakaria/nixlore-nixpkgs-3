From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add myself as maintainer for parsek.
Date: Mon, 17 Nov 2014 08:46:42 +0000
Message-ID: <5012.patch.98a06ff71f05@nixpkgs.nixlore.dev>
In-Reply-To: <5012@nixpkgs.nixlore.dev>
References: <5012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5012/commits/98a06ff71f057ffdfb3b5cd2e441b9dad62d01fd
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                   | 1 +
 pkgs/development/libraries/haskell/parsek/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fe58405eb10e..b919fde0153c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -84,6 +84,7 @@
   joachifm = "Joachim Fasting <joachifm@fastmail.fm>";
   joamaki = "Jussi Maki <joamaki@gmail.com>";
   joelteon = "Joel Taylor <me@joelt.io>";
+  jpbernardy = "Jean-Philippe Bernardy <jeanphilippe.bernardy@gmail.com>";
   jwiegley = "John Wiegley <johnw@newartisans.com>";
   kkallio = "Karn Kallio <tierpluspluslists@gmail.com>";
   koral = "Koral <koral@mailoo.org>";
diff --git a/pkgs/development/libraries/haskell/parsek/default.nix b/pkgs/development/libraries/haskell/parsek/default.nix
index ebde6d7ca409..6ca9cd719b1f 100644
--- a/pkgs/development/libraries/haskell/parsek/default.nix
+++ b/pkgs/development/libraries/haskell/parsek/default.nix
@@ -8,7 +8,8 @@ cabal.mkDerivation (self: {
   sha256 = "197hjys71f9qgsw83w3wrmijimjzvb9cy4kywkqr95ack8a7pizn";
   meta = {
     description = "Parallel Parsing Processes";
-    license = "GPL";
+    license = self.stdenv.lib.licenses.gpl3;
     platforms = self.ghc.meta.platforms;
+    maintainers = with self.stdenv.lib.maintainers; [ jpbernardy ];
   };
 })
