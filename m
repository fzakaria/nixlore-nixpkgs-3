From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pq-doctor: init at 0.20.1
Date: Fri, 18 Dec 2026 16:20:34 +0000
Message-ID: <604279.patch.68e8e588242c@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/68e8e588242c1e78b9997840e3db3bdfc95e3c39
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162034.u3po_EMdYAZMTpDL8cpixP5DepG3Ewu8MzNpm3CEfMM@z>

Post-quantum readiness audit CLI for hosts, endpoints, containers,
Kubernetes and clouds. Builds from source with rustPlatform, installs
shell completions and the man page.
---
 maintainers/maintainer-list.nix       |  6 +++
 pkgs/by-name/pq/pq-doctor/package.nix | 59 +++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pq/pq-doctor/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4211dc2f66a..168635d2c217 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9421,6 +9421,12 @@
     githubId = 114606360;
     email = "fabric.soul7@gmail.com";
   };
+  fakiolinho = {
+    name = "Marios Fakiolas";
+    email = "m.fakiolas@hotmail.gr";
+    github = "fakiolinho";
+    githubId = 2962687;
+  };
   fallenbagel = {
     name = "fallenbagel";
     github = "fallenbagel";
diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
new file mode 100644
index 000000000000..6e034a0d855d
--- /dev/null
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  aws-lc,
+  installShellFiles,
+  inetutils,
+  pkg-config,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pq-doctor";
+  version = "0.20.1";
+
+  src = fetchFromGitHub {
+    owner = "fakiolinho";
+    repo = "pq-doctor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dwvEkVmGDKmzZWdTpm/9FiHl12+NGCSGEUpGHynyKk4=";
+  };
+
+  cargoHash = "sha256-VTfQfN/b21tKTBOwqfFIlRv26tugAGjpB3uHNfyrFu0=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  nativeCheckInputs = [ inetutils ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pq-doctor \
+      --bash <($out/bin/pq-doctor completions bash) \
+      --fish <($out/bin/pq-doctor completions fish) \
+      --zsh <($out/bin/pq-doctor completions zsh)
+    $out/bin/pq-doctor man > pq-doctor.1
+    installManPage pq-doctor.1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Post-quantum readiness audit for hosts, endpoints, containers, Kubernetes and clouds";
+    homepage = "https://fakiolinho.github.io/pq-doctor/";
+    changelog = "https://github.com/fakiolinho/pq-doctor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fakiolinho ];
+    mainProgram = "pq-doctor";
+    platforms = lib.platforms.unix;
+  };
+})
