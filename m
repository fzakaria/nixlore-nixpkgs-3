From: "smolsheep" <smolsheep@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wang-fonts: init at 1.3.0
Date: Thu, 10 Dec 2026 09:04:50 +0000
Message-ID: <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
In-Reply-To: <600243@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243/commits/eeec4cba08bec5dc8839c9138af591163455fb95
X-GitHub-Login: smolsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wang-fonts/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/wa/wang-fonts/package.nix

diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
new file mode 100644
index 000000000000..e5f98528f44e
--- /dev/null
+++ b/pkgs/by-name/wa/wang-fonts/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installFonts,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wang-fonts";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+  ];
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/wangfonts/wangfonts-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dkScZxup9+VlGLPbWBDFAzo66f7zhqbItuteFVkaU+c=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Chinese TrueType fonts by Dr. Hann-Tzong Wang";
+    homepage = "https://code.google.com/archive/p/wangfonts/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ sheep ];
+    platforms = lib.platforms.all;
+  };
+})
