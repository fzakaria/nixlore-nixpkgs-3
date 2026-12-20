From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openbsd.localeData: add package
Date: Sun, 20 Dec 2026 17:42:31 +0000
Message-ID: <605140.patch.ef01ac0a3330@nixpkgs.nixlore.dev>
In-Reply-To: <605140@nixpkgs.nixlore.dev>
References: <605140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605140/commits/ef01ac0a3330f1647b9d768866e4d963312b7cdd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/localeData.nix           | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/localeData.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/localeData.nix b/pkgs/os-specific/bsd/openbsd/pkgs/localeData.nix
new file mode 100644
index 000000000000..c1ee687bb98b
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/localeData.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  mkDerivation,
+  mklocale,
+}:
+
+mkDerivation {
+  pname = "locale-data-openbsd";
+  path = "share/locale/ctype";
+  noCC = true;
+
+  extraNativeBuildInputs = [ mklocale ];
+
+  postInstall = ''
+    mkdir -p "$out/share/doc/$pname"
+    sed '/^ENCODING/,$d' en_US.UTF-8.src > "$out/share/doc/$pname/COPYING"
+  '';
+
+  meta = {
+    description = "OpenBSD UTF-8 character classification data";
+    license = lib.licenses.unicode-dfs-2016;
+    platforms = lib.platforms.openbsd ++ lib.platforms.linux;
+  };
+}
