From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antec-flux-pro-display: init at 1.2
Date: Tue, 07 Jul 2026 06:02:45 +0000
Message-ID: <539162.patch.668cbf931c14@nixpkgs.nixlore.dev>
In-Reply-To: <539162@nixpkgs.nixlore.dev>
References: <539162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539162/commits/668cbf931c14a0d7b398db7f47589e9f7a68c086
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/antec-flux-pro-display/package.nix     | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/an/antec-flux-pro-display/package.nix

diff --git a/pkgs/by-name/an/antec-flux-pro-display/package.nix b/pkgs/by-name/an/antec-flux-pro-display/package.nix
new file mode 100644
index 000000000000..036514be7833
--- /dev/null
+++ b/pkgs/by-name/an/antec-flux-pro-display/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  lm_sensors,
+  udevCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "antec-flux-pro-display";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "Reikooters";
+    repo = "antec-flux-pro-display";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-trRSo1SBR2hGXyaDmIz2Ul2JuASzQkq16sQ78Y9kfg8=";
+  };
+  cargoHash = "sha256-Jl06uXEkkd4z7t8VVf1knr33c8MDiMD9nj1X3XPbEh4=";
+
+  buildInputs = [ lm_sensors ];
+
+  nativeBuildInputs = [ udevCheckHook ];
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp ${finalAttrs.src}/sample/udev/*.rules $out/etc/udev/rules.d
+
+    # Remove plugdev group in favor of uaccess tag
+    sed -i 's/, GROUP="plugdev"//' $out/etc/udev/rules.d/*.rules
+  '';
+
+  meta = {
+    homepage = "https://github.com/Reikooters/antec-flux-pro-display";
+    description = "Antec Flux Pro Hardware Display Service";
+    mainProgram = "antec-flux-pro-display";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.kruziikrel13 ];
+    platforms = lib.platforms.linux;
+  };
+})
