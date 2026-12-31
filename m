From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vague-gtk-theme: init at 0-unstable-2026-07-10
Date: Thu, 31 Dec 2026 11:28:30 +0000
Message-ID: <609789.patch.0a0483eb67d0@nixpkgs.nixlore.dev>
In-Reply-To: <609789@nixpkgs.nixlore.dev>
References: <609789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609789/commits/0a0483eb67d030c44fa6d78b0a25bd18df87ca4e
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112830.RPChztDW-896HSoUGgMkgimFTf-aZXK66v-eRgNBcmA@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/va/vague-gtk-theme/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/va/vague-gtk-theme/package.nix

diff --git a/pkgs/by-name/va/vague-gtk-theme/package.nix b/pkgs/by-name/va/vague-gtk-theme/package.nix
new file mode 100644
index 000000000000..5e2d73fe4728
--- /dev/null
+++ b/pkgs/by-name/va/vague-gtk-theme/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "vague-gtk-theme";
+  version = "0-unstable-2026-07-10";
+
+  src = fetchFromGitHub {
+    owner = "vague-theme";
+    repo = "vague-gtk";
+    rev = "e5180198074932c1fcca904fa150866a04908e8e";
+    hash = "sha256-eEP4r/0Kb7RyB45pSe47bHwAx40gG/3XWGlr/UB7g4g=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes
+    cp -r Vague Vague-hdpi Vague-xhdpi $out/share/themes/
+    install -Dm644 LICENSE $out/share/licenses/vague-gtk-theme/LICENSE
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Dark, low-contrast GTK theme with pastel colors";
+    homepage = "https://github.com/vague-theme/vague-gtk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vimlinuz ];
+    platforms = lib.platforms.linux;
+  };
+}
