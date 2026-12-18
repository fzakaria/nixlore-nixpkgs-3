From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radarr: add package_info, let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:05 +0000
Message-ID: <604374.patch.d73a30282407@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/d73a302824076d9ac095bc527e90a842f04d1ddd
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 nixos/tests/radarr.nix             | 23 +++++++++++++++++------
 pkgs/by-name/ra/radarr/package.nix | 21 ++++++++++++++++-----
 2 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/radarr.nix b/nixos/tests/radarr.nix
index 49737485826e..d26fbea97f37 100644
--- a/nixos/tests/radarr.nix
+++ b/nixos/tests/radarr.nix
@@ -7,12 +7,23 @@
   nodes.machine =
     { pkgs, ... }:
     {
-      services.radarr.enable = true;
+      services.radarr = {
+        enable = true;
+        settings.auth.apikey = "radarrnixostest";
+      };
     };
 
-  testScript = ''
-    machine.wait_for_unit("radarr.service")
-    machine.wait_for_open_port(7878)
-    machine.succeed("curl --fail http://localhost:7878/")
-  '';
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+
+      machine.wait_for_unit("radarr.service")
+      machine.wait_for_open_port(7878)
+      machine.succeed("curl --fail http://localhost:7878/")
+
+      with subtest("Radarr leaves updates to Nix"):
+        status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${nodes.machine.services.radarr.settings.auth.apikey}' http://localhost:7878/api/v3/system/status"))
+        assert status["packageUpdateMechanism"] == "external", status
+    '';
 }
diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
index 485ba66a87f6..14456e86e0b6 100644
--- a/pkgs/by-name/ra/radarr/package.nix
+++ b/pkgs/by-name/ra/radarr/package.nix
@@ -12,6 +12,7 @@
   fixup-yarn-lock,
   nodejs,
   nixosTests,
+  formats,
   # update script
   writers,
   python3Packages,
@@ -38,7 +39,7 @@ let
   };
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
-buildDotnetModule {
+buildDotnetModule (finalAttrs: {
   pname = "radarr";
   inherit version src;
 
@@ -66,13 +67,16 @@ buildDotnetModule {
   postBuild = ''
     yarn --offline run build --env production
   '';
+  installPath = "${placeholder "out"}/lib/radarr/bin";
+
   postInstall =
     lib.optionalString withFFmpeg ''
-      rm -- "$out/lib/radarr/ffprobe"
-      ln -s -- "$ffprobe" "$out/lib/radarr/ffprobe"
+      rm -- "$dotnetInstallPath"/ffprobe
+      ln -s -- "$ffprobe" "$dotnetInstallPath"/ffprobe
     ''
     + ''
-      cp -a -- _output/UI "$out/lib/radarr/UI"
+      cp -a -- _output/UI "$dotnetInstallPath"/UI
+      cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
     '';
 
   nugetDeps = ./deps.json;
@@ -154,6 +158,13 @@ buildDotnetModule {
   ];
 
   passthru = {
+    package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
+      PackageAuthor = "[NixOS](https://nixos.org)";
+      PackageVersion = finalAttrs.version;
+      UpdateMethod = "External";
+      UpdateMethodMessage = "Radarr is managed by Nix. Update it through your system configuration.";
+    };
+
     tests = {
       inherit (nixosTests) radarr;
     };
@@ -186,4 +197,4 @@ buildDotnetModule {
     mainProgram = "Radarr";
     # platforms inherited from dotnet-sdk.
   };
-}
+})
