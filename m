From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] secilc: init at 3.11
Date: Thu, 26 Nov 2026 14:40:52 +0000
Message-ID: <593662.patch.da04a40f827d@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/da04a40f827d926a464b0d496532b6d27a6550f9
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144052.uIqltGZ6xs86pdgOzAIZ2SAyzdZrpLILsURZSsiowsM@z>

Package secilc, the SELinux CIL compiler.

Assisted-by: Antigravity 1.5.3 (Gemini 4 Neon).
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
