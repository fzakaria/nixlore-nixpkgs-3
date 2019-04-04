From: "scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added generic builder for singularity
Date: Thu, 04 Apr 2019 16:33:05 +0000
Message-ID: <58973.patch.b073925cdbd2@nixpkgs.nixlore.dev>
In-Reply-To: <58973@nixpkgs.nixlore.dev>
References: <58973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58973/commits/b073925cdbd2a70f8e508826783b21441181b13a
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/generic.nix    | 78 +++++++++++++++++++
 .../singularity/singularity_2_6_1.nix         | 16 ++++
 .../singularity/singularity_3_0_1.nix         | 14 ++++
 pkgs/top-level/all-packages.nix               |  9 ++-
 4 files changed, 116 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/virtualization/singularity/generic.nix
 create mode 100644 pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
 create mode 100644 pkgs/applications/virtualization/singularity/singularity_3_0_1.nix

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
new file mode 100644
index 000000000000..dd23de9ae204
--- /dev/null
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -0,0 +1,78 @@
+{stdenv
+, removeReferencesTo
+, lib
+, fetchgit
+, fetchFromGitHub
+, utillinux
+, openssl
+, coreutils
+, gawk
+, go
+, which
+, makeWrapper
+, squashfsTools
+, buildGoPackage
+
+# Attributes inherit from specific versions
+, version
+, src
+}:
+
+with lib;
+
+buildGoPackage rec {
+    
+  name = "singularity-${version}";
+
+  inherit src;
+
+  goPackagePath = "github.com/sylabs/singularity";
+  goDeps = ./deps.nix;
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ removeReferencesTo utillinux which makeWrapper ];
+  propagatedBuildInputs = [ coreutils squashfsTools ];
+
+  postConfigure = ''
+    find . -name vendor -type d -print0 | xargs -0 rm -rf
+
+    cd go/src/github.com/sylabs/singularity
+
+    patchShebangs .
+    sed -i 's|defaultEnv := "/bin:/usr/bin:/sbin:/usr/sbin:/usr/local/bin:/usr/local/sbin"|defaultEnv := "${stdenv.lib.makeBinPath propagatedBuildInputs}"|' src/cmd/singularity/cli/singularity.go
+
+    ./mconfig -V ${version} -p $bin --localstatedir=/var
+    touch builddir/.dep-done
+    touch builddir/vendors-done
+
+    # Don't install SUID binaries
+    sed -i 's/-m 4755/-m 755/g' builddir/Makefile
+
+    # Point to base gopath
+    sed -i "s|^cni_vendor_GOPATH :=.*\$|cni_vendor_GOPATH := $NIX_BUILD_TOP/go/src/github.com/containernetworking/plugins/plugins|" builddir/Makefile
+  '';
+
+  buildPhase = ''
+    make -C builddir
+  '';
+
+  installPhase = ''
+    make -C builddir install LOCALSTATEDIR=$bin/var
+    chmod 755 $bin/libexec/singularity/bin/starter-suid
+  '';
+
+  postFixup = ''
+    find $bin/ -type f -executable -exec remove-references-to -t ${go} '{}' + || true
+
+    # These etc scripts shouldn't have their paths patched
+    cp etc/actions/* $bin/etc/singularity/actions/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.sylabs.io/;
+    description = "Application containers for linux";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.jbedo ];
+  };
+}
diff --git a/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix b/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
new file mode 100644
index 000000000000..8732d30c87de
--- /dev/null
+++ b/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
@@ -0,0 +1,16 @@
+{ stdenv, callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+
+  name = "singularity-${version}";
+  
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "sylabs";
+    repo = "singularity";
+    rev = "v${version}";
+    sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";
+  };
+
+}
diff --git a/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix b/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix
new file mode 100644
index 000000000000..cad5d9769f87
--- /dev/null
+++ b/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix
@@ -0,0 +1,14 @@
+{ stdenv, callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+
+version = "3.0.1";
+
+src = fetchFromGitHub {
+    owner = "sylabs";
+    repo = "singularity";
+    rev = "v${version}";
+    sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";
+  };
+  
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f20da89540df..00f3618f55d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17891,10 +17891,17 @@ in
 
   slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
 
-  singularity = callPackage ../applications/virtualization/singularity {
+  singularity_2_6_1 = callPackage ../applications/virtualization/singularity/singularity_2_6_1.nix { 
     # XXX: the build is finding references to Go when compiled with go v1.12
     go = go_1_11;
   };
+  
+  singularity_3_0_1 = callPackage ../applications/virtualization/singularity_3_0_1.nix {
+    # XXX: the build is finding references to Go when compiled with go v1.12
+    go = go_1_11;
+  };
+
+  singularity = singularity_3_0_1;
 
   spectmorph = callPackage ../applications/audio/spectmorph { };
 
