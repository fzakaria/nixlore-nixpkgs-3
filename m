From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] Allow specifying meta for buildHex and buildErlang.
Date: Sat, 12 Dec 2015 13:16:23 +0000
Message-ID: <11651.patch.acaf2c179ee5@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/acaf2c179ee5884f330ad6acd5362377319cce87
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds "meta" for meck package as a test.
---
 pkgs/development/erlang-modules/build-erlang.nix | 5 +++++
 pkgs/development/erlang-modules/build-hex.nix    | 5 +++++
 pkgs/development/erlang-modules/hex/meck.nix     | 8 +++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/erlang-modules/build-erlang.nix b/pkgs/development/erlang-modules/build-erlang.nix
index fcb22a401937..19320f0394c3 100644
--- a/pkgs/development/erlang-modules/build-erlang.nix
+++ b/pkgs/development/erlang-modules/build-erlang.nix
@@ -3,6 +3,7 @@
 { name, version
 , buildInputs ? [], erlangDeps ? []
 , postPatch ? ""
+, meta ? {}
 , ... }@attrs:
 
 with stdenv.lib;
@@ -53,6 +54,10 @@ stdenv.mkDerivation (attrs // {
     runHook postInstall
   '';
 
+  meta = {
+    inherit (erlang.meta) platforms;
+  } // meta;
+
   passthru = {
     packageName = name;
     inherit erlangDeps;
diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index 6fd8983d4117..a14cd3add55e 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -6,6 +6,7 @@
 , buildInputs ? [], erlangDeps ? [], pluginDeps ? []
 , postPatch ? ""
 , compilePorts ? false
+, meta ? {}
 , ... }@attrs:
 
 with stdenv.lib;
@@ -88,6 +89,10 @@ stdenv.mkDerivation (attrs // {
     sha256 = sha256;
   };
 
+  meta = {
+    inherit (erlang.meta) platforms;
+  } // meta;
+
   passthru = {
     packageName = name;
     inherit erlangDeps;
diff --git a/pkgs/development/erlang-modules/hex/meck.nix b/pkgs/development/erlang-modules/hex/meck.nix
index f0a4da5392c5..5af8a15a908d 100644
--- a/pkgs/development/erlang-modules/hex/meck.nix
+++ b/pkgs/development/erlang-modules/hex/meck.nix
@@ -1,7 +1,13 @@
-{ buildHex }:
+{ stdenv, buildHex }:
 
 buildHex {
   name = "meck";
   version = "0.8.3";
   sha256 = "1dh2rhks1xly4f49x89vbhsk8fgwkx5zqp0n98mnng8rs1rkigak";
+
+  meta = {
+    description = "A mocking framework for Erlang";
+    homepage = "https://github.com/eproxus/meck";
+    license = stdenv.lib.licenses.apsl20;
+  };
 }
