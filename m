From: "Ben Booth" <benwbooth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ding-libs: init at 0.5.0
Date: Thu, 14 Apr 2016 17:44:32 +0000
Message-ID: <14697.patch.6379645543d9@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697/commits/6379645543d9aed4eb696efc276691f17ac18f11
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ding-libs/default.nix | 44 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/ding-libs/default.nix

diff --git a/pkgs/tools/misc/ding-libs/default.nix b/pkgs/tools/misc/ding-libs/default.nix
new file mode 100644
index 000000000000..f2159e001c0d
--- /dev/null
+++ b/pkgs/tools/misc/ding-libs/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, glibc, doxygen, check }:
+
+let
+  name = "ding-libs";
+  version = "0.5.0";
+in stdenv.mkDerivation {
+  inherit name;
+  inherit version;
+
+  src = fetchurl {
+    url = "https://fedorahosted.org/released/${name}/${name}-${version}.tar.gz";
+    sha256 = "dab937537a05d7a7cbe605fdb9b3809080d67b124ac97eb321255b35f5b172fd";
+  };
+
+  enableParallelBuilding = true;
+  buildInputs = [ glibc doxygen check ];
+
+  preConfigure = ''
+    configureFlags="--prefix=/ --disable-static"
+  '';
+
+  buildPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    make all docs
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    make check
+  '';
+
+  installPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    make DESTDIR="$out/" install
+  '';
+
+  meta = {
+    description = "'D is not GLib' utility libraries";
+    homepage = https://fedorahosted.org/sssd/;
+    maintainers = with stdenv.lib.maintainers; [ benwbooth ];
+    license = [ stdenv.lib.licenses.gpl3 stdenv.lib.licenses.lgpl3 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ae94c8d7473..78869934b679 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3569,6 +3569,8 @@ in
     gnutls = gnutls;
   });
 
+  ding-libs = callPackage ../tools/misc/ding-libs { };
+
   vtun = callPackage ../tools/networking/vtun { };
 
   weather = callPackage ../applications/misc/weather { };
