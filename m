From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/88] kraft-invoicing: init at 2.1.0
Date: Sun, 04 Oct 2026 18:43:55 +0000
Message-ID: <570239.patch.6ecfb7613f3a@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/6ecfb7613f3a6359371fa1461334995ee815edba
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kraft-invoicing/package.nix | 69 +++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/kr/kraft-invoicing/package.nix

diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
new file mode 100644
index 000000000000..dca9c83a3212
--- /dev/null
+++ b/pkgs/by-name/kr/kraft-invoicing/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  libgit2,
+  kdePackages,
+  stdenv,
+  cmake,
+  python3,
+  nix-update-script,
+}:
+let
+  pythonEnv = python3.withPackages (
+    p: with p; [
+      weasyprint
+    ]
+  );
+in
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
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ pythonEnv ])
+  ];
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
