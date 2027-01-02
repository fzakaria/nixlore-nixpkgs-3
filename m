From: "Tetragon4" <Tetragon4@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linelf: init at 1.0.0
Date: Sat, 02 Jan 2027 06:34:58 +0000
Message-ID: <610451.patch.d1cd4a765c81@nixpkgs.nixlore.dev>
In-Reply-To: <610451@nixpkgs.nixlore.dev>
References: <610451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610451/commits/d1cd4a765c812fdbfaac730b83ea6cd0dbc9168b
X-GitHub-Login: tetragongd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linelf/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/li/linelf/package.nix

diff --git a/pkgs/by-name/li/linelf/package.nix b/pkgs/by-name/li/linelf/package.nix
new file mode 100644
index 000000000000..00c7d8391f8a
--- /dev/null
+++ b/pkgs/by-name/li/linelf/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitea,
+  python3,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "linelf";
+  version = "1.0.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Tetragon4";
+    repo = "linelf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3wLBUigkdRK6I+6QczgwAELYiRoPi5BGYRiby7N3epM=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    python3
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 linelf $out/bin/linelf
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "linelf";
+      exec = "linelf %F";
+      icon = "linelf";
+      desktopName = "LinELF";
+      comment = "Selection-first modal text editor (LinELF Is Not ELF)";
+      categories = [
+        "Utility"
+        "TextEditor"
+      ];
+      terminal = true;
+    })
+  ];
+
+  meta = {
+    description = "Selection-first modal text editor (LinELF Is Not ELF)";
+    homepage = "https://codeberg.org/Tetragon4/linelf/src/branch/main";
+    license = lib.licenses.mit; # Match your repo's LICENSE file
+    maintainers = with lib.maintainers; [ tetragon4d ];
+    mainProgram = "linelf";
+    platforms = lib.platforms.unix;
+  };
+})
+
