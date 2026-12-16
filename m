From: "Ivan Tverdokhleb" <mbkchelofficialdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysprint: init at 4.8.5
Date: Wed, 16 Dec 2026 16:23:20 +0000
Message-ID: <603256.patch.63b8852d90da@nixpkgs.nixlore.dev>
In-Reply-To: <603256@nixpkgs.nixlore.dev>
References: <603256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603256/commits/63b8852d90da23c293cfa5bfd29c5e913526026e
X-GitHub-Login: MBKCHEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysprint/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysprint/package.nix

diff --git a/pkgs/by-name/sy/sysprint/package.nix b/pkgs/by-name/sy/sysprint/package.nix
new file mode 100644
index 000000000000..6e759f0e71e6
--- /dev/null
+++ b/pkgs/by-name/sy/sysprint/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  hwdata,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sysprint";
+  version = "4.8.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MBKCHEL";
+    repo = "SysPrint";
+    tag = version;
+    hash = "sha256-gq4O2f/biTASrfL7lyHOIeMWtYjL4jfgQe8S9tKfAaQ=";
+  };
+
+  cargoHash = "sha256-pc7HGbeNKQaDLPH2nW+4r+QdoJ0VVJi58YiY9slEExo=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
+
+  postInstall = ''
+    installShellCompletion \
+      --bash --name sysprint completions/sysprint.bash \
+      --zsh  --name _sysprint completions/_sysprint \
+      --fish --name sysprint.fish completions/sysprint.fish
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/sysprint \
+      --prefix XDG_DATA_DIRS : ${hwdata}/share
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and lightweight ASCII system information fetch tool";
+    homepage = "https://github.com/MBKCHEL/SysPrint";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "sysprint";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      amnez3a
+      mbkchel
+    ];
+  };
+}
