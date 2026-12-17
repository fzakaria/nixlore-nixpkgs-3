From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unudhcpd: init at 0.5.0
Date: Thu, 17 Dec 2026 14:28:34 +0000
Message-ID: <603787.patch.4685034ab888@nixpkgs.nixlore.dev>
In-Reply-To: <603787@nixpkgs.nixlore.dev>
References: <603787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603787/commits/4685034ab888fe7679b2d5f36e76caf3693e6b62
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/un/unudhcpd/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/un/unudhcpd/package.nix

diff --git a/pkgs/by-name/un/unudhcpd/package.nix b/pkgs/by-name/un/unudhcpd/package.nix
new file mode 100644
index 000000000000..e9b0b844d1c8
--- /dev/null
+++ b/pkgs/by-name/un/unudhcpd/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  coreutils,
+  meson,
+  ninja,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unudhcpd";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://gitlab.nura.eco/nura/unudhcpd";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-trf12gSp0tHIKt1yJ1GwVAH7QZxhd4iZbgJFCAheJJg=";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "version : '0.1'" "version : '${finalAttrs.version}'"
+
+    substituteInPlace unudhcpd@.service \
+      --replace-fail "/usr/bin/unudhcpd" "$out/bin/unudhcpd" \
+      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extremely basic DHCP server that only issues one IP address";
+    homepage = "https://gitlab.nura.eco/nura/unudhcpd";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "unudhcpd";
+  };
+})
