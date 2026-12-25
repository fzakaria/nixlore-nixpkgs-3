From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bifrost: add passthru.buildPlugin
Date: Fri, 25 Dec 2026 16:22:12 +0000
Message-ID: <607281.patch.f9e6cb453219@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/f9e6cb4532195c2c6c1b2e2d6024ca5111ff204f
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index dff3110eb836..61806ce39b1c 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -73,6 +73,52 @@ buildGo127Module (finalAttrs: {
 
   passthru = {
     inherit ui;
+
+    # Go only loads a plugin whose packages shared with the host were built
+    # identically, so the plugin is compiled inside the host module against the
+    # host's vendored dependencies; its own go.mod and go.sum are dropped.
+    buildPlugin =
+      {
+        pname,
+        version,
+        src,
+        meta ? { },
+      }:
+      finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+        pname = "bifrost-plugin-${pname}";
+        inherit version;
+        # `src` stays the host's: the plugin is built inside it.
+        __intentionallyOverridingVersion = true;
+
+        inherit (finalAttrs.finalPackage) goModules;
+
+        postPatch = ''
+          cp -R --no-preserve=all ${src} transports/nix-plugin
+          rm -f transports/nix-plugin/go.{mod,sum}
+        '';
+
+        preBuild = "";
+
+        buildPhase = ''
+          runHook preBuild
+          go build -p "$NIX_BUILD_CORES" -buildmode=plugin -o ${pname}.so ./nix-plugin
+          runHook postBuild
+        '';
+
+        installPhase = ''
+          runHook preInstall
+          install -Dm444 ${pname}.so "$out/lib/bifrost/${pname}.so"
+          runHook postInstall
+        '';
+
+        passthru = { };
+
+        meta = {
+          inherit (previousAttrs.meta) platforms;
+        }
+        // meta;
+      });
+
     tests = { inherit (nixosTests) bifrost; };
     updateScript = nix-update-script {
       extraArgs = [
