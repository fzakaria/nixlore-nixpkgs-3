From: "Himadri Bhattacharjee" <107522312+lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-grotesk: init at 2.0.0
Date: Fri, 14 Feb 2025 11:44:56 +0000
Message-ID: <382019.patch.747c61329d90@nixpkgs.nixlore.dev>
In-Reply-To: <382019@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019/commits/747c61329d90ea3222cb57a557fb9ac543c71cb0
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-grotesk/package.nix | 43 +++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sp/space-grotesk/package.nix

diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
new file mode 100644
index 000000000000..fc9d93d2bcca
--- /dev/null
+++ b/pkgs/by-name/sp/space-grotesk/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "space-grotesk";
+  version = "2.0.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/floriankarsten/space-grotesk/releases/download/${version}/SpaceGrotesk-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-niwd5E3rJdGmoyIFdNcK5M9A9P2rCbpsyZCl7CDv7I8=";
+  };
+
+  nativeBuildInputs = [
+    installFonts
+  ];
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  meta = {
+    homepage = "https://floriankarsten.github.io/space-grotesk";
+    description = "Proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";
+    longDescription = ''
+      Space Grotesk is a proportional sans-serif typeface variant based on Colophon
+      Foundry's fixed-width Space Mono family (2016). Originally designed by Florian
+      Karsten in 2018, Space Grotesk retains the monospace's idiosyncratic details
+      while optimizing for improved readability at non-display sizes.
+    '';
+    changelog = "https://github.com/floriankarsten/space-grotesk/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.lavafroth ];
+  };
+}
