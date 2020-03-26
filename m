From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:04:47 +0000
Message-ID: <83438.patch.a55600c48476@nixpkgs.nixlore.dev>
In-Reply-To: <83438@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438/commits/a55600c484760ef9c4834dec7d838fb712baf2a7
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 31882a0938e6..31d79d5e1613 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -5,6 +5,7 @@
 , bundlerEnv
 , defaultGemConfig
 , v8
+, nixosTests
 }:
 
 let
@@ -49,11 +50,12 @@ in stdenv.mkDerivation rec {
     sha256 = "1nfvfrlbimfhi2dfsk4y6pbv1rbxxwkbnazm9br5cfiikc54zv3b";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   buildInputs = [
     rubyEnv
     rubyEnv.wrappedRuby
     rubyEnv.bundler
-    makeWrapper
   ];
 
   postPatch = ''
@@ -69,6 +71,7 @@ in stdenv.mkDerivation rec {
 
   passthru = {
     inherit rubyEnv;
+    inherit (nixosTests) discourse;
   };
 
   meta = with lib; {
