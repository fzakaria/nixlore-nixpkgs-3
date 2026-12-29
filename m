From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.paperwm: init at 51.0.0
Date: Tue, 29 Dec 2026 22:27:18 +0000
Message-ID: <609175.patch.969b24ce8023@nixpkgs.nixlore.dev>
In-Reply-To: <609175@nixpkgs.nixlore.dev>
References: <609175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609175/commits/969b24ce8023d595ab1ee1b59bd5560d0bef4efe
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 .../gnome/extensions/paperwm/default.nix      | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/paperwm/default.nix

diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index c815bf760c39..3beaa8981575 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -14,4 +14,5 @@
   "systemd-manager@hardpixel.eu" = callPackage ./systemd-manager { };
   "unite@hardpixel.eu" = callPackage ./unite { };
   "valent@andyholmes.ca" = callPackage ./valent { };
+  "paperwm@paperwm.github.com" = callPackage ./paperwm { };
 }
diff --git a/pkgs/desktops/gnome/extensions/paperwm/default.nix b/pkgs/desktops/gnome/extensions/paperwm/default.nix
new file mode 100644
index 000000000000..32a157890992
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/paperwm/default.nix
@@ -0,0 +1,50 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  glib,
+  nix-update-script,
+  lib,
+  bash,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "paperwm";
+  version = "51.0.0";
+
+  src = fetchFromGitHub {
+    owner = "paperwm";
+    repo = "PaperWM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m01roFOC/iGHWlKer6X/Qn+MWDl6NJ1YG0KPz3IiqH4=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    make schemas/gschemas.compiled
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/gnome-shell/extensions/${finalAttrs.passthru.extensionUuid}"
+    cp -r *.js *.json *.css *.ui schemas/ resources/ config/ "$out/share/gnome-shell/extensions/${finalAttrs.passthru.extensionUuid}"
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [ glib ];
+  makeFlags = [ "SHELL=${lib.getExe bash}" ];
+
+  passthru = {
+    extensionUuid = "paperwm@paperwm.github.com";
+    extensionPortalSlug = "paperwm";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Tiled scrollable window management for GNOME Shell";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Merded ];
+    platforms = lib.platforms.linux;
+    homepage = "https://github.com/paperwm/PaperWM";
+  };
+})
