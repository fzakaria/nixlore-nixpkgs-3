From: "Nicholas Malcolm" <nicholas.malcolm@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustique: init at v0.6.2
Date: Sun, 20 Dec 2026 16:33:28 +0000
Message-ID: <605116.patch.bab66c2da304@nixpkgs.nixlore.dev>
In-Reply-To: <605116@nixpkgs.nixlore.dev>
References: <605116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605116/commits/bab66c2da304d4d80613a33da4f4e54f1d0101e7
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustique/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustique/package.nix

diff --git a/pkgs/by-name/ru/rustique/package.nix b/pkgs/by-name/ru/rustique/package.nix
new file mode 100644
index 000000000000..869c54b9bdff
--- /dev/null
+++ b/pkgs/by-name/ru/rustique/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  cacert,
+}:
+let
+  pname = "rustique";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "Tekunogosu";
+    repo = "Rustique";
+    rev = "v${version}";
+    hash = "sha256-TUXMPR0/QU9Z+7Sd98FAbMC85JTc6ZUsugCavYRktEg=";
+  };
+
+in
+rustPlatform.buildRustPackage {
+  inherit pname version src;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    installShellFiles
+    cacert # needed for generating shell completions
+  ];
+
+  # tries to use clang and /usr/bin/mold
+  # use the GNU toolchain from stdenv
+  postPatch = "rm -vf .cargo/config.toml";
+  cargoLock.lockFile = "${src}/Cargo.lock";
+
+  postInstall = ''
+    mv $out/bin/rustique-cli $out/bin/rustique
+
+    # Rustique needs to write config files before doing anything
+    export HOME=$(mktemp -d)
+    $out/bin/rustique misc
+
+    installShellCompletion --cmd rustique \
+      --bash <($out/bin/rustique misc -g bash) \
+      --fish <($out/bin/rustique misc -g fish) \
+      --zsh <($out/bin/rustique misc -g zsh)
+  '';
+
+  meta = {
+    description = "The best Vintage Story mod manager you've never used";
+    homepage = "https://github.com/Tekunogosu/Rustique";
+    changelog = "https://github.com/Tekunogosu/Rustique/blob/${src.rev}/changelog.md";
+    license = lib.licenses.mit;
+    mainProgram = "rustique";
+  };
+}
