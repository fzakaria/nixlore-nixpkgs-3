From: "W. Winnett" <60406893+wwinnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skani: init at 0.4.0
Date: Sat, 19 Dec 2026 02:25:58 +0000
Message-ID: <604484.patch.0d71e10fe4e4@nixpkgs.nixlore.dev>
In-Reply-To: <604484@nixpkgs.nixlore.dev>
References: <604484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604484/commits/0d71e10fe4e4265bdaa0f354b6d75fc55d6e5367
X-GitHub-Login: wwinnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skani/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sk/skani/package.nix

diff --git a/pkgs/by-name/sk/skani/package.nix b/pkgs/by-name/sk/skani/package.nix
new file mode 100644
index 000000000000..0ae977494590
--- /dev/null
+++ b/pkgs/by-name/sk/skani/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "skani";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bluenote-1577";
+    repo = "skani";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V6F/M9GDtgdJeW243D6riBUG/1JXwTDmQYzx6siQC2M=";
+  };
+
+  cargoHash = "sha256-8mhFzc45ZB7cvKGp71E568gAfjg7TkV1sm2IimQGL20=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Accurate, fast average nucleotide identity (ANI) calculation for MAGs, genomes, and databases";
+    homepage = "https://github.com/bluenote-1577/skani";
+    changelog = "https://github.com/bluenote-1577/skani/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      wwinnett
+    ];
+    mainProgram = "skani";
+  };
+})
