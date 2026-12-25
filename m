From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openshell-driver-podman: init at 0.1.14
Date: Fri, 25 Dec 2026 13:39:45 +0000
Message-ID: <607220.patch.9c89ace3f412@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/9c89ace3f412485ca0c2c7b718c016340c195218
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133945.NkWyWnJ8KLbKiAsPPxZbUtxHtzhzSfiPRQjIc3gO2MU@z>

OpenShell moved its Docker, Podman and VM drivers to the desktop
repository as separate programs. The repository has no release tags, so
this uses the commit whose lockfile pins openshell v0.1.14.

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 .../op/openshell-driver-podman/package.nix    | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/op/openshell-driver-podman/package.nix

diff --git a/pkgs/by-name/op/openshell-driver-podman/package.nix b/pkgs/by-name/op/openshell-driver-podman/package.nix
new file mode 100644
index 000000000000..fddf9bad04a4
--- /dev/null
+++ b/pkgs/by-name/op/openshell-driver-podman/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  aws-lc,
+  openshell,
+  versionCheckHook,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openshell-driver-podman";
+  inherit (openshell) version;
+  __structuredAttrs = true;
+
+  # The desktop repository has no release tags. Use the commit whose Cargo.lock
+  # pins the openshell crates to the tag of the packaged gateway.
+  src = fetchFromGitHub {
+    owner = "ai-openshell";
+    repo = "desktop";
+    rev = "a3843cb1cce87f50683cc5cda7e37bec01b6697a";
+    hash = "sha256-NCwF7zsptbTGw5684IdB/MF+lL+JfYJZTNbFFWq21Cw=";
+  };
+
+  cargoHash = "sha256-wnPgu6u3M/ZZ1FKPdy7LbJ+Da09qswzCry1QDd4IET4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  postPatch = ''
+    # build scripts of the vendored openshell crates read ../../proto
+    cp -r ${openshell.src}/proto "$cargoDepsCopy/proto"
+  '';
+
+  cargoBuildFlags = [
+    "--package"
+    "openshell-driver-podman"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  env = {
+    # read by the vendored openshell-core at compile time
+    OPENSHELL_GIT_VERSION = finalAttrs.version;
+    OPENSHELL_IMAGE_TAG = finalAttrs.version;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    inherit (openshell.meta) license maintainers;
+    description = "Podman compute driver launched by the OpenShell gateway";
+    homepage = "https://github.com/ai-openshell/desktop";
+    mainProgram = "openshell-driver-podman";
+    platforms = lib.platforms.linux;
+  };
+})
