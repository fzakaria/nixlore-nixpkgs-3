From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] semver-tool: run install hooks
Date: Sun, 25 Nov 2018 00:28:19 +0000
Message-ID: <51004.patch.240e5c3c1f54@nixpkgs.nixlore.dev>
In-Reply-To: <51004@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004/commits/240e5c3c1f54f5f84a759298e390b1a51eaad72c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/semver-tool/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
index fda54d68b0bf..ce34517cf9a6 100644
--- a/pkgs/development/tools/misc/semver-tool/default.nix
+++ b/pkgs/development/tools/misc/semver-tool/default.nix
@@ -16,8 +16,10 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     install src/semver $out/bin
+    runHook postInstall
   '';
 
   meta = with lib; {
