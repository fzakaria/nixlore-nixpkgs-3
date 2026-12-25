From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bifrost: add passthru.buildPlugin
Date: Fri, 25 Dec 2026 16:22:12 +0000
Message-ID: <607281.patch.fa0e8fa06039@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/fa0e8fa060390ffc8f97df1a29d5e690cfad9fec
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index 5ec2c13f35fa..e6755ea77623 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -68,6 +68,50 @@ buildGo127Module (finalAttrs: {
 
   passthru = {
     inherit ui;
+
+    # Go requires plugins to be built against identical host dependencies,
+    # so they are built inside the host module using host's vendored modules.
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
