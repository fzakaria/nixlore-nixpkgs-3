From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] presage: reinit at 2.1.0
Date: Mon, 14 Dec 2026 21:29:03 +0000
Message-ID: <602501.patch.144f8799e439@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/144f8799e4391e891ec255390bd08ff122ca74c6
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reintroduce presage in nixpkgs. The new package uses a forked maintained
by the SailfishOS keyboard team.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/pr/presage/package.nix | 64 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 -
 2 files changed, 64 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pr/presage/package.nix

diff --git a/pkgs/by-name/pr/presage/package.nix b/pkgs/by-name/pr/presage/package.nix
new file mode 100644
index 000000000000..98ec2f4c0745
--- /dev/null
+++ b/pkgs/by-name/pr/presage/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  doxygen,
+  graphviz,
+  help2man,
+  hunspell,
+  marisa,
+  pkg-config,
+  sqlite,
+  tinyxml-2,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "presage";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "sailfish-keyboard";
+    repo = "presage";
+    tag = finalAttrs.version;
+    hash = "sha256-Cr/HESjAJI3QMFDQWXR/kQMeWN098PmI2aO6pysWrhE=";
+  };
+
+  outputs = [
+    "bin"
+    "dev"
+    "lib"
+    "man"
+    "out"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    doxygen
+    graphviz
+    help2man
+    pkg-config
+  ];
+
+  buildInputs = [
+    hunspell
+    marisa
+    sqlite
+    tinyxml-2
+  ];
+
+  configureFlags = [
+    "--enable-documentation"
+    "--localstatedir=/var"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Intelligent predictive text entry system";
+    homepage = "https://github.com/sailfish-keyboard/presage";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5027d4fb4935..a4cd10e598a2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2367,7 +2367,6 @@ mapAliases {
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
   premid = throw "'premid' has been removed, as it has been archived upstream since July 2024. Consider using the browser extension instead."; # Added 2026-04-04
-  presage = throw "presage has been removed, as it has been unmaintained since 2018"; # Added 2025-06-19
   preserves-nim = throw "'preserves-nim' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   primusLib = warnAlias "'primusLib' has been renamed to 'primus-lib'" primus-lib; # Added 2026-02-12
   prisma = prisma_7; # Added 2025-12-19
