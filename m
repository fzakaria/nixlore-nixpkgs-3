From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lappverk: init at 0.1.0
Date: Mon, 29 Dec 2025 06:15:04 +0000
Message-ID: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
In-Reply-To: <474975@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975/commits/a163facfddefeba49577a4b93f950e48b242e367
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lappverk/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/la/lappverk/package.nix

diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
new file mode 100644
index 000000000000..a7f9ad16df8f
--- /dev/null
+++ b/pkgs/by-name/la/lappverk/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  libgit2,
+  openssl,
+  zlib,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lappverk";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "natkr";
+    repo = "lappverk";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nn0t8PWHAsG631KFWIcgzZBlGiFQmpEqHwLDhfRCNHk=";
+  };
+
+  cargoHash = "sha256-4sD8uTJvX9xaxi/Ert+o/3z+L2bkAqiF4aACWDillnI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  meta = {
+    description = "Tool for modifying other people's software";
+    homepage = "https://codeberg.org/natkr/lappverk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sinavir ];
+    mainProgram = "lappverk";
+  };
+})
