From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] clampazzo: init at 0.2.0-unstable-2026-12-11
Date: Mon, 14 Dec 2026 21:29:04 +0000
Message-ID: <602501.patch.d90aa2a9ee25@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/d90aa2a9ee250ce4e4c59bcb29f836d2ac0ff8ea
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212904.gJFWPaMrzr-o149VmGulOqxn_8PB5cLryRd6dbt6e28@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/cl/clampazzo/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/cl/clampazzo/package.nix

diff --git a/pkgs/by-name/cl/clampazzo/package.nix b/pkgs/by-name/cl/clampazzo/package.nix
new file mode 100644
index 000000000000..c67410432eca
--- /dev/null
+++ b/pkgs/by-name/cl/clampazzo/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  just,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clampazzo";
+  # Use unstable for fixed systemd service
+  version = "0.2.0-unstable-2026-12-11";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.nura.eco";
+    owner = "nura";
+    repo = "clampazzo";
+    rev = "8b55655eb71ecd4ec2a5dfb95111f4a630d81e57";
+    hash = "sha256-lXYdXoxLq0aXuSKf3zHuXUm8OEUoAIyKJInm0eoUEus=";
+  };
+
+  cargoHash = "sha256-kzhB5QXoTdwrIAniJiupRKwCpgtCesqgy3M0+4rQsAg=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    just
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    PREFIX="$out" just install
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    description = "Deamon for increasing UI responsiveness";
+    homepage = "https://gitlab.nura.eco/nura/clampazzo";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "clampazzo";
+  };
+})
