From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dsssl: init at 1.79
Date: Sun, 13 Dec 2026 11:35:10 +0000
Message-ID: <601807.patch.0eb0f2c70730@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/0eb0f2c707303db79051a993ab430b8f87bbeeb8
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113510.UeRX1e_nbOUeQmUYhFvo4ZwIjO2ZhDtqIvXAthdu-nQ@z>

---
 pkgs/by-name/ds/dsssl/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ds/dsssl/package.nix

diff --git a/pkgs/by-name/ds/dsssl/package.nix b/pkgs/by-name/ds/dsssl/package.nix
new file mode 100644
index 000000000000..1b6c0fcc2a55
--- /dev/null
+++ b/pkgs/by-name/ds/dsssl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dsssl";
+  version = "1.79";
+
+  src = fetchurl {
+    url = "https://downloads.sourceforge.net/project/docbook/docbook-dsssl/${finalAttrs.version}/docbook-dsssl-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-LzKeEgvunvQvvddN3WDgXkl4bFp5U6D/TGgK5r3w4rw=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dst=$out/share/sgml/docbook/dsssl-stylesheets
+    mkdir -p "$dst"
+    cp -r catalog common contrib dtds frames html images lib olink print "$dst/"
+    cp -r VERSION "$dst/" 2>/dev/null || true
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  meta = {
+    description = "DSSSL stylesheets for DocBook";
+    homepage = "https://github.com/docbook/wiki/wiki/DocBookDssslStylesheets";
+    downloadPage = "https://downloads.sourceforge.net/project/docbook/docbook-dsssl/";
+    license = {
+      fullName = "DocBook DSSSL Stylesheet License";
+      url = "https://github.com/docbook/wiki/wiki/DocBookDssslStylesheets";
+      free = true;
+      redistributable = true;
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
