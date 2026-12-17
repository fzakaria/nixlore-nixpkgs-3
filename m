From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensorbox: init at 0.2.0
Date: Thu, 17 Dec 2026 15:57:45 +0000
Message-ID: <603822.patch.21a1f7554b8a@nixpkgs.nixlore.dev>
In-Reply-To: <603822@nixpkgs.nixlore.dev>
References: <603822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603822/commits/21a1f7554b8a6044551e0c95611cb862fe92d54a
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/se/sensorbox/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/se/sensorbox/package.nix

diff --git a/pkgs/by-name/se/sensorbox/package.nix b/pkgs/by-name/se/sensorbox/package.nix
new file mode 100644
index 000000000000..036c6a9788f9
--- /dev/null
+++ b/pkgs/by-name/se/sensorbox/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  libadwaita,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sensorbox";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "solderchef";
+    repo = "sensorbox";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-UNfdIzrXXHaCTJIMAytvqJPsDkdM9taI3gnyj6KfvBs=";
+  };
+
+  cargoHash = "sha256-KwxNVY7uTptXhNHOjMDDERPbIBIeArJlao92PL6uiec=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux sensor recorder with IIO and Qualcomm SSC backends";
+    homepage = "https://gitlab.com/solderchef/sensorbox";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ phodina ];
+    mainProgram = "sensorbox";
+    platforms = lib.platforms.linux;
+  };
+})
