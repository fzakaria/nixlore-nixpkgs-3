From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] targetcli: rename from targetcli-fb
Date: Fri, 01 Jan 2027 20:25:49 +0000
Message-ID: <610270.patch.7ea409324862@nixpkgs.nixlore.dev>
In-Reply-To: <610270@nixpkgs.nixlore.dev>
References: <610270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610270/commits/7ea409324862d72cb4210cbdddff40d93c2e846b
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is called targetcli since [v3.0.0]. This also unbreaks the build,
which is currently failing because of pythonMetadataCheckHook.

Essentially a revert of 6e79d0d383c2dd3770d12495fea84a0f35a298fa because
upstream change its mind.

[v3.0.0]: https://github.com/open-iscsi/targetcli-fb/commit/1d648f4264500c97aa20a8e6f8481a53cc1ecce3
---
 .../services/networking/iscsi/target.nix      |  2 +-
 pkgs/by-name/ta/targetcli-fb/package.nix      | 53 -------------------
 pkgs/by-name/ta/targetcli/package.nix         | 53 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 +-
 4 files changed, 55 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ta/targetcli-fb/package.nix
 create mode 100644 pkgs/by-name/ta/targetcli/package.nix

diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index 3154271b4dd6..f6c0739d0622 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -34,7 +34,7 @@ in
       mode = "0600";
     };
 
-    environment.systemPackages = with pkgs; [ targetcli-fb ];
+    environment.systemPackages = with pkgs; [ targetcli ];
 
     boot.kernelModules = [
       "configfs"
diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
deleted file mode 100644
index 9f006bb3a3c8..000000000000
--- a/pkgs/by-name/ta/targetcli-fb/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  wrapGAppsNoGuiHook,
-  gobject-introspection,
-  glib,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "targetcli-fb";
-  version = "3.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "open-iscsi";
-    repo = "targetcli-fb";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ajBKlgnXeksvEkewo93PIeqwI9X90NvLNf6YxzC0824=";
-  };
-
-  build-system = with python3Packages; [
-    hatch-vcs
-    hatchling
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsNoGuiHook
-    gobject-introspection
-  ];
-  buildInputs = [ glib ];
-
-  dependencies = with python3Packages; [
-    configshell-fb
-    rtslib-fb
-    pygobject3
-  ];
-
-  postInstall = ''
-    install -D targetcli.8 -t $out/share/man/man8/
-    install -D targetclid.8 -t $out/share/man/man8/
-  '';
-
-  meta = {
-    description = "Command shell for managing the Linux LIO kernel target";
-    homepage = "https://github.com/open-iscsi/targetcli-fb";
-    changelog = "https://github.com/open-iscsi/targetcli-fb/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "targetcli";
-  };
-})
diff --git a/pkgs/by-name/ta/targetcli/package.nix b/pkgs/by-name/ta/targetcli/package.nix
new file mode 100644
index 000000000000..77ecfa8dbd97
--- /dev/null
+++ b/pkgs/by-name/ta/targetcli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsNoGuiHook,
+  gobject-introspection,
+  glib,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "targetcli";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "targetcli-fb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ajBKlgnXeksvEkewo93PIeqwI9X90NvLNf6YxzC0824=";
+  };
+
+  build-system = with python3Packages; [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+  buildInputs = [ glib ];
+
+  dependencies = with python3Packages; [
+    configshell-fb
+    rtslib-fb
+    pygobject3
+  ];
+
+  postInstall = ''
+    install -D targetcli.8 -t $out/share/man/man8/
+    install -D targetclid.8 -t $out/share/man/man8/
+  '';
+
+  meta = {
+    description = "Command shell for managing the Linux LIO kernel target";
+    homepage = "https://github.com/open-iscsi/targetcli-fb";
+    changelog = "https://github.com/open-iscsi/targetcli-fb/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "targetcli";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 25c437e904ef..42492ebc5bcc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2829,7 +2829,7 @@ mapAliases {
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taradino-shareware = throw "'taradino-shareware' has been dropped because the regular 'taradino' executable now supports the shareware version as well. You need to provide your own shareware WAD now, e.g., from <http://icculus.org/rott/share/1rott13.zip>"; # Added 2026-12-05
-  targetcli = throw "'targetcli' has been renamed to/replaced by 'targetcli-fb'"; # Converted to throw 2025-10-27
+  targetcli-fb = warnAlias "'targetcli-fb' has been renamed to 'targetcli'" targetcli; # Added 2027-01-01
   targetPlatform = warnAlias "'targetPlatform' has been renamed to/replaced by 'stdenv.targetPlatform'" stdenv.targetPlatform; # Converted to warning 2025-10-28
   taro = throw "'taro' has been renamed to/replaced by 'taproot-assets'"; # Converted to throw 2025-10-27
   tartube-yt-dlp = warnAlias "'tartube-yt-dlp' has been removed as 'tartube' uses 'yt-dlp' by default now." tartube; # Added 2026-11-14
