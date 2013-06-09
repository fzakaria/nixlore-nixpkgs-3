From: "Benjamin Cahill" <ben@benjamincahill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add rmlint, a tool for removing duplicate files
Date: Sun, 09 Jun 2013 18:37:39 +0000
Message-ID: <605.patch.6e6181bc89b9@nixpkgs.nixlore.dev>
In-Reply-To: <605@nixpkgs.nixlore.dev>
References: <605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605/commits/6e6181bc89b9df5a8ea6d74bb3a45fe58293bcba
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rmlint/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/misc/rmlint/default.nix

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
new file mode 100644
index 000000000000..993e20c7beba
--- /dev/null
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -0,0 +1,19 @@
+{ fetchurl, stdenv, glibc }:
+
+stdenv.mkDerivation rec {
+  name = "rmlint-1.0.8";
+
+  src = fetchurl {
+    url = "https://github.com/downloads/sahib/rmlint/rmlint_1.0.8.tar.gz";
+    sha256 = "bea39a5872b39d3596e756f242967bc5bde6febeb996fdcd63fbcf5bfdc75f01";
+  };
+
+  makeFlags="DESTDIR=$(out)";
+
+  meta = {
+    description = "A tool to remove duplicates and other lint";
+    homepage = "https://github.com/sahib/rmlint";
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66f1c4fdfa4c..a54ed4d0ca10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1559,6 +1559,8 @@ let
 
   ripmime = callPackage ../tools/networking/ripmime {};
 
+  rmlint = callPackage ../tools/misc/rmlint {};
+
   rng_tools = callPackage ../tools/security/rng-tools { };
 
   rsnapshot = callPackage ../tools/backup/rsnapshot {
