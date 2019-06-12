From: =?utf-8?q?Andr=C3=A9_Stylianos_Ramos?= <andre.stylianos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joker: 0.12.2 -> 0.12.4
Date: Wed, 12 Jun 2019 03:46:25 +0000
Message-ID: <63013.patch.94545c30c58e@nixpkgs.nixlore.dev>
In-Reply-To: <63013@nixpkgs.nixlore.dev>
References: <63013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63013/commits/94545c30c58e94b1ecc37c60d5abd016520c77dc
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/joker/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
index c3b494783e74..ba65c00f1e9d 100644
--- a/pkgs/development/interpreters/joker/default.nix
+++ b/pkgs/development/interpreters/joker/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "joker-${version}";
-  version = "0.12.2";
+  version = "0.12.4";
 
   goPackagePath = "github.com/candid82/joker";
 
@@ -10,11 +10,13 @@ buildGoPackage rec {
     rev = "v${version}";
     owner = "candid82";
     repo = "joker";
-    sha256 = "0cqz8k53fzz3xqx9czk3hgq164dsbvnk51s0j29g1bmkbl51c2vm";
+    sha256 = "1swi991khmyhxn6w6xsdqp1wbyx3qmd9d7yhpwvqasyxp8gg3szm";
   };
 
   preBuild = "go generate ./...";
 
+  postBuild = "rm go/bin/sum256dir";
+
   dontInstallSrc = true;
 
   excludedPackages = "gen"; # Do not install private generators.
