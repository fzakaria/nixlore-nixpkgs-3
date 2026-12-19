From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dux-edit: init at 2.2.0
Date: Sat, 19 Dec 2026 09:40:15 +0000
Message-ID: <604582.patch.7423c8d33a5a@nixpkgs.nixlore.dev>
In-Reply-To: <604582@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582/commits/7423c8d33a5a8f304a24d23009c3cd4748ec09f7
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-edit/package.nix | 91 ++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/du/dux-edit/package.nix

diff --git a/pkgs/by-name/du/dux-edit/package.nix b/pkgs/by-name/du/dux-edit/package.nix
new file mode 100644
index 000000000000..d7e0ed48b101
--- /dev/null
+++ b/pkgs/by-name/du/dux-edit/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildGo127Module,
+  dux-qt-runtime,
+  fetchFromGitHub,
+  hunspell,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "dux-edit";
+  version = "2.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-edit";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-0rplNib3CnAfAZ4ykCdDbbjdk5gkzwFWbLyx9QvAns4=";
+  };
+
+  modRoot = "core";
+
+  vendorHash = "sha256-OetwjTrjqA4AP57IRS7oJFCGrJJrklS4R1gyR+7UzSM=";
+
+  subPackages = [ "cmd/dedit" ];
+
+  # Embeds the QML UI into the binary, as upstream's Makefile does for
+  # releases. Untagged builds carry no UI and require an external shell dir.
+  tags = [ "withshell" ];
+
+  postPatch = ''
+    make -C core QTRUNTIME=0 sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  postInstall = ''
+    ${dux-qt-runtime.wrapDuxApp {
+      program = "dedit";
+      extraArgs = ''
+        --prefix PATH : ${lib.makeBinPath [ hunspell ]}
+      '';
+    }}
+
+    install -Dm644 $src/assets/dev.duxlabs.edit.desktop \
+      $out/share/applications/dev.duxlabs.edit.desktop
+    install -Dm644 $src/assets/dev.duxlabs.edit.svg \
+      $out/share/icons/hicolor/scalable/apps/dev.duxlabs.edit.svg
+
+    install -Dm644 $src/assets/dev.duxlabs.edit.metainfo.xml -t $out/share/metainfo
+    install -Dm644 $src/assets/dev.duxlabs.edit.policy -t $out/share/polkit-1/actions
+    substituteInPlace $out/share/polkit-1/actions/dev.duxlabs.edit.policy \
+      --replace-fail /usr/bin/dedit $out/libexec/dedit
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dedit \
+      --bash <($out/bin/dedit completion bash) \
+      --fish <($out/bin/dedit completion fish) \
+      --zsh <($out/bin/dedit completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Text and document editor for the Dux desktop";
+    homepage = "https://github.com/duxlabs-dev/dux-edit";
+    changelog = "https://github.com/duxlabs-dev/dux-edit/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dedit";
+    platforms = lib.platforms.linux;
+  };
+})
