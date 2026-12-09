From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] weztermPlugins.chord: init at 1.3.2
Date: Wed, 09 Dec 2026 10:45:48 +0000
Message-ID: <599780.patch.4d8e311d8cd4@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/4d8e311d8cd4d20649c0c88bc0fab73e3cead546
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../we/wezterm/plugins/chord/package.nix      | 36 +++++++++++++++++++
 pkgs/by-name/we/wezterm/plugins/default.nix   |  8 +++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/we/wezterm/plugins/chord/package.nix
 create mode 100644 pkgs/by-name/we/wezterm/plugins/default.nix

diff --git a/pkgs/by-name/we/wezterm/plugins/chord/package.nix b/pkgs/by-name/we/wezterm/plugins/chord/package.nix
new file mode 100644
index 000000000000..86a38295f216
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/plugins/chord/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chord";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "sravioli";
+    repo = "chord.wz";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-tdZp9n7hRmbYF0gsfqJHA91motH+VVjIwQNwgWuwJXI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -R . $out
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  passthru.weztermPlugin = true;
+
+  meta = {
+    description = "Vim-style key mapping and hints for WezTerm";
+    homepage = "https://github.com/sravioli/chord.wz";
+    downloadPage = "https://github.com/sravioli/chord.wz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/we/wezterm/plugins/default.nix b/pkgs/by-name/we/wezterm/plugins/default.nix
new file mode 100644
index 000000000000..ac24c80535c8
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/plugins/default.nix
@@ -0,0 +1,8 @@
+{
+  lib,
+  config,
+  callPackage,
+}:
+{
+  chord = callPackage ./chord/package.nix { };
+}
