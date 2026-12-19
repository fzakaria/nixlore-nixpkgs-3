From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada: fix tests when cross-compiling
Date: Sat, 19 Dec 2026 02:47:32 +0000
Message-ID: <604493.patch.3ea146bfe671@nixpkgs.nixlore.dev>
In-Reply-To: <604493@nixpkgs.nixlore.dev>
References: <604493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604493/commits/3ea146bfe671917d8e973833e6fdba19eb189823
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ad/ada/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index a2e016096e24..e09e0ba4f6cd 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -12,6 +12,10 @@
   nix-update-script,
 }:
 
+let
+  canRunCrossTests =
+    stdenv.buildPlatform != stdenv.hostPlatform && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ada";
   version = "4.1.1";
@@ -42,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     gbenchmark
   ];
 
+  # CTest runs the fuzzer tests as `env <name>` when cross-compiling.
+  ${if canRunCrossTests then "preCheck" else null} = ''
+    export PATH="$PWD/tests:$PATH"
+  '';
+
   cmakeFlags = [
     # uses CPM that requires network access
     (lib.cmakeBool "ADA_TOOLS" false)
