From: "Levizor" <levizor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] lain-grub-theme: init at 1.0.1
Date: Sat, 26 Dec 2026 20:31:41 +0000
Message-ID: <607759.patch.5eab563e3f3f@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/5eab563e3f3f18040e1d9c85aba721c665e8d706
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lain-grub-theme/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/la/lain-grub-theme/package.nix

diff --git a/pkgs/by-name/la/lain-grub-theme/package.nix b/pkgs/by-name/la/lain-grub-theme/package.nix
new file mode 100644
index 000000000000..2a712a866531
--- /dev/null
+++ b/pkgs/by-name/la/lain-grub-theme/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lain-grub-theme";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "uiriansan";
+    repo = "LainGrubTheme";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-qk0uadFVTQeproT8ZODTYTDg7BBd5Ae4XQekWEWyBHQ=";
+  };
+
+  dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r lain $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Serial Experiments Lain theme for GRUB";
+    homepage = "https://github.com/uiriansan/LainGrubTheme";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Levizor ];
+    platforms = lib.platforms.linux;
+  };
+})
