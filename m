From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sonarr: let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:04 +0000
Message-ID: <604374.patch.c6ca487ed72f@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/c6ca487ed72fb76ad527db7c43b6cdec898b4b0e
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 nixos/tests/sonarr.nix             | 23 +++++++++++++++++------
 pkgs/by-name/so/sonarr/package.nix | 24 +++++++++++++-----------
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/sonarr.nix b/nixos/tests/sonarr.nix
index 2c6237f51c54..797be604a9dd 100644
--- a/nixos/tests/sonarr.nix
+++ b/nixos/tests/sonarr.nix
@@ -7,12 +7,23 @@
   nodes.machine =
     { pkgs, ... }:
     {
-      services.sonarr.enable = true;
+      services.sonarr = {
+        enable = true;
+        settings.auth.apikey = "sonarrnixostest";
+      };
     };
 
-  testScript = ''
-    machine.wait_for_unit("sonarr.service")
-    machine.wait_for_open_port(8989)
-    machine.succeed("curl --fail http://localhost:8989/")
-  '';
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+
+      machine.wait_for_unit("sonarr.service")
+      machine.wait_for_open_port(8989)
+      machine.succeed("curl --fail http://localhost:8989/")
+
+      with subtest("Sonarr leaves updates to Nix"):
+        status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${nodes.machine.services.sonarr.settings.auth.apikey}' http://localhost:8989/api/v3/system/status"))
+        assert status["packageUpdateMechanism"] == "external", status
+    '';
 }
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 4b49584ac1fa..a8a7a36c7d66 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -12,6 +12,7 @@
   fixup-yarn-lock,
   nodejs,
   nixosTests,
+  formats,
   # update script
   writers,
   python3Packages,
@@ -70,7 +71,7 @@ let
   };
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
-buildDotnetModule {
+buildDotnetModule (finalAttrs: {
   pname = "sonarr";
   inherit version src;
 
@@ -101,18 +102,12 @@ buildDotnetModule {
     yarn --offline run build
   '';
   postInstall =
-    let
-      packageInfo = writers.writeText "package_info" ''
-        PackageVersion=${version}
-        PackageAuthor=[NixOS](https://nixos.org)
-      '';
-    in
     lib.optionalString withFFmpeg ''
-      ln -sf -- "$ffprobe" "$out/lib/sonarr/bin/ffprobe"
+      ln -sf -- "$ffprobe" "$dotnetInstallPath"/ffprobe
     ''
     + ''
-      cp -a -- _output/UI "$out/lib/sonarr/bin/UI"
-      ln -s ${packageInfo} $out/lib/sonarr/package_info
+      cp -a -- _output/UI "$dotnetInstallPath"/UI
+      cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
     '';
   # Add an alias for compatibility with Sonarr v3 package.
   postFixup = ''
@@ -193,6 +188,13 @@ buildDotnetModule {
   ];
 
   passthru = {
+    package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
+      PackageAuthor = "[NixOS](https://nixos.org)";
+      PackageVersion = finalAttrs.version;
+      UpdateMethod = "External";
+      UpdateMethodMessage = "Sonarr is managed by Nix. Update it through your system configuration.";
+    };
+
     tests = {
       inherit (nixosTests) sonarr;
     };
@@ -225,4 +227,4 @@ buildDotnetModule {
     mainProgram = "Sonarr";
     # platforms inherited from dotnet-sdk.
   };
-}
+})
