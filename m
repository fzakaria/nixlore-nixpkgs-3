From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] secilc: init at 3.11
Date: Thu, 24 Dec 2026 03:41:44 +0000
Message-ID: <606769.patch.6d1692dc9a7c@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/6d1692dc9a7c17c966d8d4f076bebe29e9819526
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package secilc, the SELinux CIL compiler.

Assisted-by: Antigravity 1.5.3 (Gemini 4 Neon).
(cherry picked from commit 808be94bc2fff25fcbd04644656e888de7c2fd8d)
---
 pkgs/by-name/se/secilc/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/se/secilc/package.nix

diff --git a/pkgs/by-name/se/secilc/package.nix b/pkgs/by-name/se/secilc/package.nix
new file mode 100644
index 000000000000..1333d978fc07
--- /dev/null
+++ b/pkgs/by-name/se/secilc/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libsepol,
+  xmlto,
+  docbook_xml_dtd_42,
+  docbook_xsl,
+  findXMLCatalogs,
+  checkpolicy,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "secilc";
+  version = "3.11";
+  inherit (libsepol) se_url;
+
+  src = fetchurl {
+    url = "${finalAttrs.se_url}/${finalAttrs.version}/secilc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-H7feAF01rgrG/4+PyVXQihW1waZ+lhuX75h1dq8NsRo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    xmlto
+    docbook_xml_dtd_42
+    docbook_xsl
+    findXMLCatalogs
+  ];
+
+  buildInputs = [ libsepol ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  checkTarget = "test";
+  nativeCheckInputs = [ checkpolicy ];
+
+  meta = {
+    description = "SELinux Common Intermediate Language (CIL) compiler";
+    homepage = "https://github.com/SELinuxProject/selinux";
+    changelog = "https://github.com/SELinuxProject/selinux/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    inherit (libsepol.meta) maintainers platforms;
+    mainProgram = "secilc";
+  };
+})
