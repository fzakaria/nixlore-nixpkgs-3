From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xrcon: init at 1.0.2
Date: Wed, 30 Dec 2026 21:14:08 +0000
Message-ID: <609578.patch.01de27891c6b@nixpkgs.nixlore.dev>
In-Reply-To: <609578@nixpkgs.nixlore.dev>
References: <609578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609578/commits/01de27891c6b433e39dc49ed1c74dd391b73266e
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrcon/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrcon/package.nix

diff --git a/pkgs/by-name/xr/xrcon/package.nix b/pkgs/by-name/xr/xrcon/package.nix
new file mode 100644
index 000000000000..26b9207547cb
--- /dev/null
+++ b/pkgs/by-name/xr/xrcon/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xrcon";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "DerGrumpf";
+    repo = "xrcon-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qmimFNGISQYLMeNptFduemkHjc1miH0Iaz0Tohs3ovU=";
+  };
+
+  cargoHash = "sha256-ZTOr60HgKDrZEHENdL1XJATEel5/OROZxYjYN1LcvlQ=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rcon client for Xonotic (DarkPlaces rcon protocol)";
+    homepage = "https://github.com/DerGrumpf/xrcon-rs";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ DerGrumpf ];
+    mainProgram = "xrcon";
+  };
+})
