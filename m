From: "Trevor Riles" <trevor.riles@code42.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] updated elixir to the latest release and added darwin to supported platforms
Date: Thu, 10 Jul 2014 17:36:40 +0000
Message-ID: <3234.patch.825381857b8a@nixpkgs.nixlore.dev>
In-Reply-To: <3234@nixpkgs.nixlore.dev>
References: <3234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3234/commits/825381857b8a5d6fcd5ab2cefe4c0b4295d0173b
X-GitHub-Login: trevorriles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index 00fe490d494a..228d49dbe60c 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchurl, erlang, rebar, makeWrapper, coreutils }:
 
 let
-  version = "0.13.3";
+  version = "0.14.2";
 in
 stdenv.mkDerivation {
   name = "elixir-${version}";
 
   src = fetchurl {
     url = "https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz";
-    sha256 = "17nb8qfyjc67g62x10l2gq0z1501xa4wry906br0w2rm8bf4j8rf";
+    sha256 = "0q84lv63zrm828kgs4iwyh2mp18iv3k9qphirlxcfkn40v3yr4cl";
   };
 
   buildInputs = [ erlang rebar makeWrapper ];
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     '';
 
     license = licenses.epl10;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.the-kenny ];
   };
 }
