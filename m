From: "Himadri Bhattacharjee" <107522312+lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-grotesk: init at 2.0.0
Date: Fri, 14 Feb 2025 11:44:56 +0000
Message-ID: <382019.patch.58ea4ad6c5dc@nixpkgs.nixlore.dev>
In-Reply-To: <382019@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019/commits/58ea4ad6c5dc8edaadfe45e586ce15831e2a65b1
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-grotesk/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sp/space-grotesk/package.nix

diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
new file mode 100644
index 000000000000..03c8c62715da
--- /dev/null
+++ b/pkgs/by-name/sp/space-grotesk/package.nix
@@ -0,0 +1,36 @@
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
+
+  src = fetchzip {
+    url = "https://github.com/floriankarsten/space-grotesk/releases/download/${version}/SpaceGrotesk-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-niwd5E3rJdGmoyIFdNcK5M9A9P2rCbpsyZCl7CDv7I8=";
+  };
+
+  nativeBuildHook = [
+    installFonts
+  ];
+
+  meta = {
+    homepage = "https://floriankarsten.github.io/space-grotesk";
+    description = "A proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";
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
