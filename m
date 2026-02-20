From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kraft-invoicing: init at 2.1.0
Date: Fri, 20 Feb 2026 19:44:47 +0000
Message-ID: <492567.patch.7c1ea96fd70c@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567/commits/7c1ea96fd70c936c0933252ce1ae04c0cd6cc60f
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kraft-invoicing/package.nix | 54 +++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/kr/kraft-invoicing/package.nix

diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
new file mode 100644
index 000000000000..65a7d793a0a4
--- /dev/null
+++ b/pkgs/by-name/kr/kraft-invoicing/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  libgit2,
+  kdePackages,
+  stdenv,
+  cmake,
+  nix-update-script
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kraft-invoicing";
+  version = "2.1.0";
+  src = fetchFromGitHub {
+    owner = "dragotin";
+    repo = "kraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mrgzlqJfr7QLFku1DaDpv5L6v9KCXWTBKQQJnDBQMEc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    with kdePackages;
+    [
+      extra-cmake-modules
+      kio
+      kidletime
+      kxmlgui
+      kcmutils
+      libplasma
+      plasma5support
+      kcontacts
+      ktexttemplate
+      akonadi
+      akonadi-contacts
+    ]
+    ++ [ libgit2 ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://volle-kraft-voraus.de";
+    description = "Kraft helps to handle your daily quotes and invoices in your small business.";
+    maintainers = [ lib.maintainers.dshatz ];
+    mainProgram = "kraft";
+  };
+})
