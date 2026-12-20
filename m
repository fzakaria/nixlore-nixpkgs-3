From: "almightywhite" <almightywhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnabar: init at 0.3.5
Date: Sun, 20 Dec 2026 16:41:14 +0000
Message-ID: <605117.patch.e6a1602c37bb@nixpkgs.nixlore.dev>
In-Reply-To: <605117@nixpkgs.nixlore.dev>
References: <605117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605117/commits/e6a1602c37bb0b2d059515f94f5246fa4c071104
X-GitHub-Login: almightywhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ci/cinnabar/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ci/cinnabar/package.nix

diff --git a/pkgs/by-name/ci/cinnabar/package.nix b/pkgs/by-name/ci/cinnabar/package.nix
new file mode 100644
index 000000000000..139c8c09e3c5
--- /dev/null
+++ b/pkgs/by-name/ci/cinnabar/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "cinnabar";
+  version = "0.3.5";
+  urlBase = "https://github.com/cinnabar-mc/cinnabar/releases/download/v${version}";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      name = "Cinnabar-${version}-x86_64.AppImage";
+      url = "${urlBase}/Cinnabar-x86_64.AppImage";
+      hash = "sha256-NUABNqqcgZxJqkLJl3+O8LQAmUeW+5Qnr9U1qDlDvW0=";
+    };
+    aarch64-linux = fetchurl {
+      name = "Cinnabar-${version}-aarch64.AppImage";
+      url = "${urlBase}/Cinnabar-aarch64.AppImage";
+      hash = "sha256-AjQO2SuzIuTamvzT8RvyHNs37WQ5K5mKMj1tlJRzG6g=";
+    };
+  };
+in
+appimageTools.wrapType2 (finalAttrs: {
+  inherit pname version;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "${stdenv.hostPlatform.system} is an unsupported platform");
+
+  extraInstallCommands = ''
+    install -Dm444 ${finalAttrs.contents}/cinnabar.desktop \
+      $out/share/applications/cinnabar.desktop
+    install -Dm444 ${finalAttrs.contents}/cinnabar.png \
+      $out/share/pixmaps/cinnabar.png
+  '';
+
+  meta = {
+    description = "Minecraft: Bedrock Edition desktop client";
+    homepage = "https://github.com/cinnabar-mc/cinnabar";
+    downloadPage = "https://github.com/cinnabar-mc/cinnabar/releases";
+    mainProgram = "cinnabar";
+    platforms = builtins.attrNames sources;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.mkLicense {
+      shortName = "polyform-noncommercial-1.0.0";
+      fullName = "PolyForm Noncommercial License 1.0.0";
+      url = "https://polyformproject.org/licenses/noncommercial/1.0.0/";
+      free = false;
+      redistributable = true;
+    };
+  };
+})
