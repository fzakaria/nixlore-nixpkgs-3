From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apx: 2.4.5 -> 3.1.2
Date: Fri, 18 Dec 2026 09:17:26 +0000
Message-ID: <604119.patch.8793d4028166@nixpkgs.nixlore.dev>
In-Reply-To: <604119@nixpkgs.nixlore.dev>
References: <604119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604119/commits/8793d402816616ad630c3bdf3e7b8aded96b2cc3
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix | 97 +++++++++++++++++++--------------
 1 file changed, 57 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 8ba1af349975..2ba7e78d6ce7 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
@@ -9,19 +10,20 @@
   curl,
   jq,
   common-updater-scripts,
+  nix-update,
   writeShellScript,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "apx";
-  version = "2.4.5";
-  versionConfig = "1.0.0";
+  version = "3.1.2";
+  versionConfig = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "Vanilla-OS";
     repo = "apx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Rfj7hrH26R9GHOPPVdCaeb1bfAw9KnPpJYXyiei90U=";
+    hash = "sha256-srui4a3ua/izjFXJGnxlp9GkDF8ttyY6T9juXvrLd5A=";
   };
 
   # Official Vanilla APX configs (stacks + package-managers)
@@ -29,74 +31,89 @@ buildGoModule (finalAttrs: {
     owner = "Vanilla-OS";
     repo = "vanilla-apx-configs";
     tag = "v${finalAttrs.versionConfig}";
-    hash = "sha256-cCXmHkRjcWcpMtgPVtQF5Q76jr1Qt2RHSLtWLQdq+aE=";
+    hash = "sha256-rn4RiaaXlT/07PZLAgY9Y1T2HlG/D/zK8jsxNOE8Du8=";
   };
 
-  vendorHash = "sha256-RoZ6sXbvIHfQcup9Ba/PpzS0eytKdX4WjDUlgB3UjfE=";
+  vendorHash = "sha256-rxJmlxEzWvLtkuEDFqpKSgqHY+5pZxQSFdngk4uT8qY=";
+
+  subPackages = [ "cmd" ];
 
   # podman needed for apx to not error when building shell completions
   nativeBuildInputs = [
     installShellFiles
-    podman
-  ];
-
-  nativeCheckInputs = [
     writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    podman
   ];
 
   ldflags = [
     "-s"
     "-w"
-    "-X 'main.Version=v${finalAttrs.version}'"
+    "-X main.Version=v${finalAttrs.version}"
   ];
 
   postPatch = ''
     substituteInPlace config/apx.json \
       --replace-fail "/usr/share/apx/distrobox/distrobox" "${distrobox}/bin/distrobox" \
       --replace-fail "/usr/share/apx" "$out/share/apx"
-    substituteInPlace settings/config.go \
-      --replace-fail "/usr/share/apx/" "$out/share/apx/"
+  '';
+
+  # APX 3 uses the Vanilla OS SDK to find config.json.
+  # Change only the system data path, preserving user and /etc overrides.
+  postConfigure = ''
+    chmod u+w vendor/github.com/vanilla-os/sdk/pkg/v1/conf
+    chmod u+w vendor/github.com/vanilla-os/sdk/pkg/v1/conf/conf.go
+    substituteInPlace vendor/github.com/vanilla-os/sdk/pkg/v1/conf/conf.go \
+      --replace-fail 'filepath.Join(b.prefix, "/usr/share", b.domain)' \
+        "filepath.Join(b.prefix, \"$out/share\", b.domain)"
   '';
 
   postInstall = ''
-    # Base configuration of apx
-    install -Dm444 config/apx.json -t $out/share/apx/
+    mv "$out/bin/cmd" "$out/bin/apx"
 
-    # Install official Vanilla configs (same as install script)
-    install -d $out/share/apx
-    cp -r ${finalAttrs.configsSrc}/stacks $out/share/apx/
-    cp -r ${finalAttrs.configsSrc}/package-managers $out/share/apx/
+    install -Dm444 config/apx.json "$out/share/apx/config.json"
+    cp -r ${finalAttrs.configsSrc}/stacks "$out/share/apx/"
+    cp -r ${finalAttrs.configsSrc}/package-managers "$out/share/apx/"
 
-    # Man pages, documentation, license
     installManPage man/man1/*
-    install -Dm444 README.md -t $out/share/docs/apx
-    install -Dm444 COPYING.md $out/share/licenses/apx/LICENSE
+    install -Dm444 README.md -t "$out/share/doc/apx"
+    install -Dm444 COPYING.md "$out/share/licenses/apx/LICENSE"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export XDG_DATA_HOME="$TMPDIR/apx-data"
+    export XDG_CONFIG_HOME="$TMPDIR/apx-config"
+
+    "$out/bin/apx" --completion bash > apx.bash
+    "$out/bin/apx" --completion fish > apx.fish
+    "$out/bin/apx" --completion zsh > apx.zsh
 
-    # apx command now works (for completions)
-    # though complains "Error: no such file or directory"
     installShellCompletion --cmd apx \
-      --bash <($out/bin/apx completion bash) \
-      --fish <($out/bin/apx completion fish) \
-      --zsh <($out/bin/apx completion zsh)
+      --bash apx.bash \
+      --fish apx.fish \
+      --zsh apx.zsh
   '';
 
   passthru.updateScript = writeShellScript "update-apx" ''
     set -euo pipefail
-        PATH=${
-          lib.makeBinPath [
-            curl
-            jq
-            common-updater-scripts
-          ]
-        }:$PATH
 
-    echo "Fetching latest version for vanilla-apx-configs..."
-    LATEST_CONFIG=$(curl -s https://api.github.com/repos/Vanilla-OS/vanilla-apx-configs/releases/latest | jq -r .tag_name | sed 's/^v//')
+    export PATH=${
+      lib.makeBinPath [
+        curl
+        jq
+        common-updater-scripts
+        nix-update
+      ]
+    }:$PATH
+
+    latestConfig=$(curl -fsSL \
+      https://api.github.com/repos/Vanilla-OS/vanilla-apx-configs/releases/latest \
+      | jq -er '.tag_name | select(type == "string" and startswith("v")) | ltrimstr("v")')
 
-    echo "Updating versionConfig to $LATEST_CONFIG..."
-    update-source-version apx "$LATEST_CONFIG" --version-key=versionConfig --source-key=configsSrc
+    update-source-version apx "$latestConfig" \
+      --version-key=versionConfig \
+      --source-key=configsSrc
 
-    echo "Updating main apx package..."
     nix-update apx
   '';
 
@@ -106,8 +123,8 @@ buildGoModule (finalAttrs: {
       Apx is the Vanilla OS package manager that allows you to install packages
       from multiple sources inside managed containers without altering the host system.
 
-      Note: This package requires Podman to be enabled in your NixOS configuration.
-      Add the following to your configuration.nix:
+      Apx requires a container engine. To use it with Podman on NixOS,
+      add the following to your configuration.nix:
 
         virtualisation.podman.enable = true;
         environment.systemPackages = with pkgs; [ apx ];
