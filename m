From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] droid-juicer: init at 0.4.3
Date: Thu, 17 Dec 2026 10:29:53 +0000
Message-ID: <603632.patch.4ea613f92c9b@nixpkgs.nixlore.dev>
In-Reply-To: <603632@nixpkgs.nixlore.dev>
References: <603632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603632/commits/4ea613f92c9bfaae2fb35e9bff138dd474d4d894
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/dr/droid-juicer/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/dr/droid-juicer/package.nix

diff --git a/pkgs/by-name/dr/droid-juicer/package.nix b/pkgs/by-name/dr/droid-juicer/package.nix
new file mode 100644
index 000000000000..845a4ee3ebea
--- /dev/null
+++ b/pkgs/by-name/dr/droid-juicer/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  systemd,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "droid-juicer";
+  version = "0.4.3";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-SDP5698VqkMTkFMYnyawmpxQtFh//+k4pNIvABep5gE=";
+  };
+
+  cargoHash = "sha256-zoFMKac44DndVVEH1u0n57de5HPFdmB6SBhxCU3n5ao=";
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  checkFlags = [
+    # reads /sys/module/firmware_class/parameters/path
+    "--skip=tests::default_main_config"
+  ];
+
+  postPatch = ''
+    # The per-device configs
+    substituteInPlace src/main.rs \
+      --replace-fail "/usr/share/droid-juicer/configs" "$out/share/droid-juicer/configs"
+
+    substituteInPlace droid-juicer.service \
+      --replace-fail "/usr/bin/droid-juicer" "$out/bin/droid-juicer" \
+      --replace-fail "/usr/sbin/reboot" "${lib.getExe' systemd "systemctl"} reboot" \
+      --replace-fail 'ExecStartPre=-/usr/bin/plymouth display-message --text="Extracting binary firmware..."' ""
+  '';
+
+  postInstall = ''
+    install -Dm644 configs/*.toml -t $out/share/droid-juicer/configs
+    install -Dm644 droid-juicer.service -t $out/lib/systemd/system
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extract firmware from Android vendor partitions";
+    homepage = "https://gitlab.com/mobian1/droid-juicer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "droid-juicer";
+  };
+})
