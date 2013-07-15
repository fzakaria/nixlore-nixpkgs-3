From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pssh-2.3.1
Date: Mon, 15 Jul 2013 11:16:10 +0000
Message-ID: <757.patch.3c8ba4724be1@nixpkgs.nixlore.dev>
In-Reply-To: <757@nixpkgs.nixlore.dev>
References: <757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/757/commits/3c8ba4724be17ac0840be2ee9c3b461e01a579bb
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pssh/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/networking/pssh/default.nix

diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
new file mode 100644
index 000000000000..275abec08da6
--- /dev/null
+++ b/pkgs/tools/networking/pssh/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, python }:
+
+stdenv.mkDerivation {
+  name = "pssh-2.3.1";
+
+  src = fetchurl {
+    url = https://parallel-ssh.googlecode.com/files/pssh-2.3.1.tar.gz;
+    sha256 = "539f8d8363b722712310f3296f189d1ae8c690898eca93627fc89a9cb311f6b4";
+  };
+
+  buildInputs = [ python ];
+
+  buildPhase = "python setup.py build";
+
+  installPhase = "python setup.py install --prefix=$out";
+
+  meta = {
+    description = "Parallel SSH tool";
+    homepage = https://code.google.com/p/parallel-ssh/;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5122bce693fb..5c0ac02ab8e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1527,6 +1527,8 @@ let
 
   psmisc = callPackage ../os-specific/linux/psmisc { };
 
+  pssh = callPackage ../tools/networking/pssh { };
+
   pstoedit = callPackage ../tools/graphics/pstoedit { };
 
   pv = callPackage ../tools/misc/pv { };
