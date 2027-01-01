From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] jellyfinPlugins: introduce namespace
Date: Fri, 01 Jan 2027 03:26:48 +0000
Message-ID: <610036.patch.0ebdf0d4ca84@nixpkgs.nixlore.dev>
In-Reply-To: <610036@nixpkgs.nixlore.dev>
References: <610036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610036/commits/0ebdf0d4ca84178cea71718157ccd97388e5a005
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin/plugins.nix | 84 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin/plugins.nix

diff --git a/pkgs/by-name/je/jellyfin/plugins.nix b/pkgs/by-name/je/jellyfin/plugins.nix
new file mode 100644
index 000000000000..2be249656c51
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin/plugins.nix
@@ -0,0 +1,84 @@
+{
+  buildDotnetModule,
+  dotnetCorePackages,
+  lib,
+  newScope,
+  nix-update-script,
+  stdenvNoCC,
+  unzip,
+}:
+let
+  mkPlugin = lib.extendMkDerivation {
+    constructDrv = buildDotnetModule;
+    extendDrvArgs =
+      _:
+      {
+        strictDeps ? true,
+        __structuredAttrs ? true,
+        dotnet-sdk ? dotnetCorePackages.sdk_10_0,
+        dotnet-runtime ? dotnetCorePackages.runtime_10_0,
+        ...
+      }:
+      {
+        inherit
+          strictDeps
+          __structuredAttrs
+          dotnet-sdk
+          dotnet-runtime
+          ;
+        passthru.updateScript = nix-update-script { };
+      };
+  };
+
+  /**
+    Example:
+      pkgs.jellyfinPlugins.mkPluginFromZip {
+        pname = "jellyfin-plugin-webhook";
+        version = "22.0.0.0";
+        src = fetchurl {
+          url = "https://repo.jellyfin.org/files/plugin/webhook/webhook_22.0.0.0.zip";
+          hash = "sha256-BdLMYKPHAhY71M24eCjyPyWXxEmkl92E3gWVQWNjElk=";
+        };
+      }
+  */
+  mkPluginFromZip =
+    {
+      pname,
+      version,
+      src,
+    }:
+    stdenvNoCC.mkDerivation {
+      inherit pname version src;
+
+      strictDeps = true;
+      __structuredAttrs = true;
+
+      nativeBuildInputs = [ unzip ];
+
+      dontUnpack = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/lib/${pname}"
+        unzip "$src" -d "$out/lib/${pname}"
+
+        runHook postInstall
+      '';
+
+      meta.description = "Jellyfin plugin";
+    };
+
+  scope = lib.makeScope newScope (
+    self:
+    (lib.packagesFromDirectoryRecursive {
+      inherit (self) callPackage;
+      directory = ./plugins;
+    })
+    // {
+      inherit mkPlugin mkPluginFromZip;
+    }
+  );
+in
+scope
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cddac4debbd9..cf062dd4e81f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2126,6 +2126,8 @@ with pkgs;
 
   importNpmLock = callPackages ../build-support/node/import-npm-lock { };
 
+  jellyfinPlugins = recurseIntoAttrs (callPackages ../by-name/je/jellyfin/plugins.nix { });
+
   ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
 
   leanblueprint = with python3Packages; toPythonApplication leanblueprint;
