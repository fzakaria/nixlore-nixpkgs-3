From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] Add atomic-ops package.
Date: Tue, 15 Apr 2014 14:02:48 +0000
Message-ID: <2281.patch.3823348143b8@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/3823348143b834e3ef63df023c33dd3f4b8aeb1b
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/atomic-ops/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/atomic-ops/default.nix

diff --git a/pkgs/development/libraries/atomic-ops/default.nix b/pkgs/development/libraries/atomic-ops/default.nix
new file mode 100644
index 000000000000..da06221c72f3
--- /dev/null
+++ b/pkgs/development/libraries/atomic-ops/default.nix
@@ -0,0 +1,28 @@
+{stdenv, fetchgit, autoconf, automake, libtool}:
+
+stdenv.mkDerivation rec {
+  baseName = "atomic-ops";
+  version = "7.4.0";
+  name="${baseName}-${version}";
+
+  buildInputs = [ autoconf automake libtool ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  src = fetchgit {
+    url = "https://github.com/ivmai/libatomic_ops";
+    rev = "a5df11ab031f7541442bac387e2ec5b6c88d8600";
+    sha256 = "0ij9i0m9lq7ipx5mbp0qpr1y95zpgiv8cp11d46sss2fs1jkj1i3";
+  };
+
+  meta = {
+    homepage = "https://github.com/ivmai/libatomic_ops";
+    description = ''
+        This package provides semi-portable access to hardware-provided
+        atomic memory update operations on a number architectures.'';
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+    maintainers = [ stdenv.lib.maintainers.ak ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80e7dc942481..8cfdd9077c12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -664,6 +664,8 @@ let
     enableStandardFeatures = true;
   });
 
+  atomicops = callPackage ../development/libraries/atomic-ops { };
+
   autossh = callPackage ../tools/networking/autossh { };
 
   bacula = callPackage ../tools/backup/bacula { };
