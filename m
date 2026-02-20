From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kraft-invoicing: init at 2.1.0
Date: Fri, 20 Feb 2026 19:44:48 +0000
Message-ID: <492567.patch.4be568f1eaaa@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567/commits/4be568f1eaaa30b515b6b193a33a87aeeef62735
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ---
 pkgs/by-name/kr/kraft-invoicing/package.nix | 54 +++++++++++++++++++++
 2 files changed, 54 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/kr/kraft-invoicing/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a23ad8f243cd..f4fd31087afb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7926,12 +7926,6 @@
     github = "DSeeLP";
     githubId = 46624152;
   };
-  dsferruzza = {
-    email = "david.sferruzza@gmail.com";
-    github = "dsferruzza";
-    githubId = 1931963;
-    name = "David Sferruzza";
-  };
   dshatz = {
     email = "dev@dshatz.com";
     github = "dshatz";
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
