From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kiri: init at 0.2.1
Date: Mon, 16 Nov 2026 13:22:15 +0000
Message-ID: <589012.patch.c628e270413a@nixpkgs.nixlore.dev>
In-Reply-To: <589012@nixpkgs.nixlore.dev>
References: <589012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589012/commits/c628e270413ad03feac5f8d84bd334d674c62599
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiri/darwin.nix  | 51 ++++++++++++++++++++++++++++++
 pkgs/by-name/ki/kiri/linux.nix   | 54 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ki/kiri/package.nix | 25 +++++++++++++++
 pkgs/by-name/ki/kiri/update.sh   | 11 +++++++
 4 files changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/ki/kiri/darwin.nix
 create mode 100644 pkgs/by-name/ki/kiri/linux.nix
 create mode 100644 pkgs/by-name/ki/kiri/package.nix
 create mode 100755 pkgs/by-name/ki/kiri/update.sh

diff --git a/pkgs/by-name/ki/kiri/darwin.nix b/pkgs/by-name/ki/kiri/darwin.nix
new file mode 100644
index 000000000000..32715c78e0ce
--- /dev/null
+++ b/pkgs/by-name/ki/kiri/darwin.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  version,
+  meta,
+  passthru,
+}:
+
+let
+  sources = {
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/libracoder/kiri/releases/download/v${version}/Kiri-${version}-arm64.tar.gz";
+      hash = "sha256-e+HCiwjy50rC70+JcqPalR+JpONfEKRh3Oyw+tm5SvI=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "kiri";
+  __structuredAttrs = true;
+  inherit version passthru;
+
+  src =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "kiri: unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+  sourceRoot = ".";
+
+  # The bundle is signed and notarized with the virtualization entitlement:
+  # stripping or rewriting anything inside it would break the signature.
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    # The tarball carries AppleDouble files that only macOS tar folds back
+    # into xattrs; left as files they invalidate the bundle's sealed resources.
+    find Kiri.app -name '._*' -delete
+    mkdir -p $out/Applications $out/bin
+    cp -R Kiri.app $out/Applications/
+    # kiri canonicalizes its own path to find Contents/Resources/guest.
+    ln -s $out/Applications/Kiri.app/Contents/MacOS/kiri $out/bin/kiri
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = builtins.attrNames sources;
+  };
+}
diff --git a/pkgs/by-name/ki/kiri/linux.nix b/pkgs/by-name/ki/kiri/linux.nix
new file mode 100644
index 000000000000..36890fef0f6e
--- /dev/null
+++ b/pkgs/by-name/ki/kiri/linux.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gnutar,
+  version,
+  meta,
+  passthru,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kiri";
+  __structuredAttrs = true;
+  inherit version passthru;
+
+  src = fetchFromGitHub {
+    owner = "libracoder";
+    repo = "kiri";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XmY66vyM/jnI0tDhKEjx8yKFXLjf/q0WojtU4/fgwxk=";
+  };
+
+  cargoHash = "sha256-zYHkfntI7KAHUA3/11StA09IWJnsiA9axkwec51utss=";
+
+  # Upstream stamps the version into Cargo.toml at release time; checkouts say 0.0.0.
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+    substituteInPlace crates/kiri/src/scan.rs \
+      --replace-fail '"/bin/tar"' '"${lib.getExe gnutar}"'
+  '';
+
+  cargoBuildFlags = [
+    "--package=kiri"
+    "--package=kiri-init"
+  ];
+
+  # The suite drives a real engine (namespaces, cgroups, a docker CLI).
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 packaging/linux/kiri.service $out/lib/systemd/system/kiri.service
+    substituteInPlace $out/lib/systemd/system/kiri.service \
+      --replace-fail /usr/bin/kiri $out/bin/kiri
+    install -Dm644 packaging/linux/dev.kiri.host-access.policy \
+      $out/share/polkit-1/actions/dev.kiri.host-access.policy
+    substituteInPlace $out/share/polkit-1/actions/dev.kiri.host-access.policy \
+      --replace-fail /usr/bin/kiri $out/bin/kiri
+  '';
+
+  meta = meta // {
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ki/kiri/package.nix b/pkgs/by-name/ki/kiri/package.nix
new file mode 100644
index 000000000000..c379ff10af98
--- /dev/null
+++ b/pkgs/by-name/ki/kiri/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+}:
+
+let
+  version = "0.2.1";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Small, fast container runtime that speaks the Docker Engine API";
+    homepage = "https://runkiri.com";
+    changelog = "https://github.com/libracoder/kiri/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ imcvampire ];
+    mainProgram = "kiri";
+  };
+in
+# macOS needs a custom guest kernel and a binary signed with Apple's
+# virtualization entitlement, neither of which can be produced in the sandbox.
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit version meta passthru;
+}
diff --git a/pkgs/by-name/ki/kiri/update.sh b/pkgs/by-name/ki/kiri/update.sh
new file mode 100755
index 000000000000..a0da647fdc7f
--- /dev/null
+++ b/pkgs/by-name/ki/kiri/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update jq gnused
+set -euo pipefail
+
+nix-update kiri --system x86_64-linux
+
+# darwin.nix takes its version from package.nix, so only the tarball hash moves.
+darwin() { nix-instantiate --eval --raw -A "kiri.src.$1" --argstr system aarch64-darwin; }
+old=$(darwin outputHash)
+new=$(nix --extra-experimental-features nix-command store prefetch-file --json "$(darwin url)" | jq -r .hash)
+sed -i "s|$old|$new|" pkgs/by-name/ki/kiri/darwin.nix
