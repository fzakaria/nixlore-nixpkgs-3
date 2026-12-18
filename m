From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prowlarr: add package_info, let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:06 +0000
Message-ID: <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/efa7430de0e9810f8ef6edd15b4304c14c7660c5
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 nixos/tests/prowlarr.nix             |  4 ++++
 pkgs/by-name/pr/prowlarr/package.nix | 17 ++++++++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 7e9a5388f5a4..00c070158c7e 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -25,6 +25,10 @@
       wait_for_prowlarr()
       prowlarr_api("tag", """--json '{"label": "migrated"}'""")
 
+    with subtest("Prowlarr leaves updates to Nix"):
+      status = json.loads(prowlarr_api("system/status"))
+      assert status["packageUpdateMechanism"] == "external", status
+
     with subtest("Prowlarr's state moves to a custom data directory"):
       machine.succeed("systemctl stop prowlarr.service")
       machine.succeed("mv /var/lib/private/prowlarr /srv/prowlarr")
diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 21b10435c99f..eba62fa50c15 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -10,6 +10,7 @@
   fixup-yarn-lock,
   nodejs,
   nixosTests,
+  formats,
   # update script
   writers,
   python3Packages,
@@ -37,7 +38,7 @@ let
   };
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
-buildDotnetModule {
+buildDotnetModule (finalAttrs: {
   pname = "prowlarr";
   inherit version src;
 
@@ -63,8 +64,11 @@ buildDotnetModule {
   postBuild = ''
     yarn --offline run build --env production
   '';
+  installPath = "${placeholder "out"}/lib/prowlarr/bin";
+
   postInstall = ''
-    cp -a -- _output/UI "$out/lib/prowlarr/UI"
+    cp -a -- _output/UI "$dotnetInstallPath"/UI
+    cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
   '';
 
   nugetDeps = ./deps.json;
@@ -141,6 +145,13 @@ buildDotnetModule {
   ];
 
   passthru = {
+    package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
+      PackageAuthor = "[NixOS](https://nixos.org)";
+      PackageVersion = finalAttrs.version;
+      UpdateMethod = "External";
+      UpdateMethodMessage = "Prowlarr is managed by Nix. Update it through your system configuration.";
+    };
+
     tests = {
       inherit (nixosTests) prowlarr;
     };
@@ -172,4 +183,4 @@ buildDotnetModule {
     mainProgram = "Prowlarr";
     # platforms inherited from dotnet-sdk.
   };
-}
+})
