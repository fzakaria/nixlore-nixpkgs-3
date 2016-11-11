From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] Added Nix-Config for eCohesion Compiler
Date: Fri, 11 Nov 2016 08:41:46 +0000
Message-ID: <20338.patch.2c08c88baaa6@nixpkgs.nixlore.dev>
In-Reply-To: <20338@nixpkgs.nixlore.dev>
References: <20338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20338/commits/2c08c88baaa659aa441fa70aac6fd173d845efd5
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix                  | 12 ++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index 1824287c823a..0a8d41ed9094 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   name = "elixir-${version}";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "elixir";
     rev = "v${version}";
-    sha256 = "0pihqgsnddrhhcpiphz170wgwlc59pd492iy4f66dajapm5k329d";
+    sha256 = "0dib7j81vgbi0npn13jj19rbrsn66cr0rm05hnhkqz6dixz96xcy";
   };
 
   buildInputs = [ erlang rebar makeWrapper ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfe611573512..7c793fd01d75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4434,6 +4434,18 @@ in
 
   drumstick = callPackage ../development/libraries/drumstick { };
 
+  ec-compiler = rec {
+    erlang = callPackage ../development/interpreters/erlang/R18.nix { 
+      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
+    };
+
+    elixir = callPackage ../development/interpreters/elixir { };
+
+    nodejs = callPackage ../development/web/nodejs/v6.nix { 
+      libtool = darwin.cctools;
+    };
+  };
+  
   ecl = callPackage ../development/compilers/ecl { };
 
   eql = callPackage ../development/compilers/eql {};
