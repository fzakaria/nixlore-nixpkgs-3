From: "Barak Bar Orion" <barak.bar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmdk: init at 1.4.1 pmdk is a persistent memory development kit
Date: Sun, 05 Aug 2018 05:29:49 +0000
Message-ID: <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
In-Reply-To: <44485@nixpkgs.nixlore.dev>
References: <44485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44485/commits/95c81c4ebe22c1dcbc1dda3c8ba3141defac0862
X-GitHub-Login: barakb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  5 +++
 pkgs/development/libraries/pmdk/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/pmdk/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7f15d80a778c..7579fd1b3900 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4577,4 +4577,9 @@
     github = "zzamboni";
     name = "Diego Zamboni";
   };
+  barakb = {
+    email = "barak.bar@gmail.com";
+    github =  "barakb";
+    name = "Barak Bar Orion";
+  };
 }
diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
new file mode 100644
index 000000000000..c6fe6feecef4
--- /dev/null
+++ b/pkgs/development/libraries/pmdk/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, doxygen, graphviz, pandoc
+}:
+
+stdenv.mkDerivation rec {
+       version = "1.4.1"; 
+       name="pmdk-${version}";
+       src = fetchFromGitHub {
+           owner = "pmem";
+           repo = "pmdk";
+           rev = version;
+           sha256 = "0ylif2ws1zz5dcfgidmm7nyhmvshclcas22gyx7zhyrkq2zs5npc";
+       };
+
+       nativeBuildInputs = [
+          pkgconfig
+          autoconf
+          automake
+          doxygen
+          graphviz
+          pandoc
+       ];
+       
+       buildFlags = [ "EXTRA_CFLAGS=-Wno-error" ];
+
+       preBuild = ''
+            substituteInPlace Makefile --replace /usr /
+            makeFlagsArray=(INSTALL=install prefix=$out)
+           '';
+
+       meta = {
+            description = "Persistent memory programming";
+            homepage = https://pmem.io/pmdk;
+            license = licenses.bsd3;
+            platforms = platforms.unix;
+            maintainers = [ maintainers.barakb ];
+	    };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c2322d5f844..a2a53a92e1ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22179,4 +22179,7 @@ with pkgs;
   powershell = callPackage ../shells/powershell { };
 
   doing = callPackage ../applications/misc/doing  { };
+  
+  pmdk = callPackage ../development/libraries/pmdk { };
+
 }
