From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fiio-k7-udev-rules: init at unstable-2026-12-10
Date: Thu, 10 Dec 2026 00:52:06 +0000
Message-ID: <600111.patch.a4f0b36dd20a@nixpkgs.nixlore.dev>
In-Reply-To: <600111@nixpkgs.nixlore.dev>
References: <600111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600111/commits/a4f0b36dd20a9fb073fd258e28fd0ef747e8c663
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fi/fiio-k7-udev-rules/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fi/fiio-k7-udev-rules/package.nix

diff --git a/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix b/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix
new file mode 100644
index 000000000000..568516049031
--- /dev/null
+++ b/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  udevCheckHook,
+  writeTextFile,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fiio-k7-udev-rules";
+  version = "0-unstable-2026-12-10";
+
+  nativeBuildInputs = [ udevCheckHook ];
+  src = writeTextFile {
+    name = "69-fiio-k7.rules";
+    text = ''
+      ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="2972", ATTRS{idProduct}=="0047", TEST=="power/control", ATTR{power/control}="on"
+    '';
+  };
+
+  dontConfigure = true;
+  dontUnpack = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src $out/lib/udev/rules.d/69-fiio-k7.rules
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fiio K7 Dac Udev Rules, To fix power cycle spam during boot and during normal computer runtime.";
+    longDescription = ''
+      Fiio K7 Dac Udev Rules. These fix power cycling on the DAC's port.
+      Without the rules, the systemd-journal is constantly spammed with attempts from Linux to power-cycle the externally powered device.
+    '';
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ kruziikrel13 ];
+  };
+})
