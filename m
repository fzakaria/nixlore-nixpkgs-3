From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lice: init at 0.4
Date: Sat, 16 Jun 2018 18:17:47 +0000
Message-ID: <42108.patch.033aec7cf6a7@nixpkgs.nixlore.dev>
In-Reply-To: <42108@nixpkgs.nixlore.dev>
References: <42108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42108/commits/033aec7cf6a7a71a669a28e827e2b8cc9cf79f81
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lice/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/lice/default.nix

diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
new file mode 100644
index 000000000000..bed1bebe60e6
--- /dev/null
+++ b/pkgs/tools/misc/lice/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+
+  package = "lice";
+  version = "0.4";
+  name = "${package}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "licenses";
+    repo = "lice";
+    rev = "71635c2544d5edf9e93af4141467763916a86624";
+    sha256 = "059f9mnq7a5pxz2iiaih0nczq1v11m9zxr221agzv85qbwr7ii9f";
+    fetchSubmodules = true;
+  };
+
+  meta = with stdenv.lib; {
+    description = "";
+    longDescription = ''
+
+  '';
+    homepage = https://github.com/licenses/lice;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ swflint ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c27d905d0828..993e30103c49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21095,6 +21095,8 @@ with pkgs;
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
 
+  lice = callPackage ../tools/misc/lice {};
+
   m33-linux = callPackage ../misc/drivers/m33-linux { };
 
   mnemonicode = callPackage ../misc/mnemonicode { };
