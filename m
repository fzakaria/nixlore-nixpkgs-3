From: "MrAbhi19" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdsfill: init at 0.1.12
Date: Fri, 01 Jan 2027 06:34:37 +0000
Message-ID: <610062.patch.884df30eb8df@nixpkgs.nixlore.dev>
In-Reply-To: <610062@nixpkgs.nixlore.dev>
References: <610062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610062/commits/884df30eb8df9bcefdd7c41c533043361b0869e3
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdsfill/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdsfill/package.nix

diff --git a/pkgs/by-name/gd/gdsfill/package.nix b/pkgs/by-name/gd/gdsfill/package.nix
new file mode 100644
index 000000000000..1bf1457458c0
--- /dev/null
+++ b/pkgs/by-name/gd/gdsfill/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gdsfill";
+  version = "0.1.12";
+
+  src = fetchFromGitHub {
+    owner = "aesc-silicon";
+    repo = "gdsfill";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fx5gV/FWHRRT9JwjLFNT/TCsIxlA1hcuH7CXtIuxalg=";
+  };
+
+  cargoHash = "sha256-okJeiIUvXduqep7ldYmLx/mDqZZtxZf4xasQ4vk5MnI=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source dummy metal fill for GDSII layouts";
+    homepage = "https://github.com/aesc-silicon/gdsfill";
+    changelog = "https://github.com/aesc-silicon/gdsfill/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [
+      lib.maintainers.MrAbhi19
+    ];
+    mainProgram = "gdsfill";
+  };
+})
