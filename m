From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charliecloud: init at 0.2.2
Date: Thu, 01 Feb 2018 08:57:43 +0000
Message-ID: <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
In-Reply-To: <34484@nixpkgs.nixlore.dev>
References: <34484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34484/commits/32d644bd9d379feba732e5c6b103a3e998fc4c46
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...UCT.md_not_present_into_bats_release.patch | 11 +++++
 .../virtualization/charliecloud/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/virtualization/charliecloud/CONDUCT.md_not_present_into_bats_release.patch
 create mode 100644 pkgs/applications/virtualization/charliecloud/default.nix

diff --git a/pkgs/applications/virtualization/charliecloud/CONDUCT.md_not_present_into_bats_release.patch b/pkgs/applications/virtualization/charliecloud/CONDUCT.md_not_present_into_bats_release.patch
new file mode 100644
index 000000000000..9eff525ce018
--- /dev/null
+++ b/pkgs/applications/virtualization/charliecloud/CONDUCT.md_not_present_into_bats_release.patch
@@ -0,0 +1,11 @@
+diff -r -u charliecloud-0.2.2.orig/Makefile charliecloud-0.2.2/Makefile
+--- charliecloud-0.2.2.orig/Makefile	2017-09-18 23:50:55.000000000 +0200
++++ charliecloud-0.2.2/Makefile	2017-11-17 17:28:15.596178797 +0100
+@@ -84,7 +84,6 @@
+ 	chmod 755 $(TEST)/chtest/*.py
+ 	install -d $(TEST)/bats.src
+ 	install -pm 644 -t $(TEST)/bats.src \
+-	        test/bats.src/CONDUCT.md test/bats.src/LICENSE \
+                 test/bats.src/README.md
+ 	install -d $(TEST)/bats.src/libexec
+ 	install -pm 755 -t $(TEST)/bats.src/libexec \
diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
new file mode 100644
index 000000000000..fbf756445286
--- /dev/null
+++ b/pkgs/applications/virtualization/charliecloud/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, bash, python }:
+
+stdenv.mkDerivation rec {
+
+  version = "0.2.2";
+  name = "charliecloud-${version}";
+  bats_version = "0.4.0";
+
+ srcs = 
+    [ (fetchurl {
+         url = "https://github.com/hpc/charliecloud/archive/v${version}.tar.gz";
+         sha256 = "0djq3j6q7zj4ignf1b87k64bg4h5aw8l0mxnshagsaskwvmhakpi";
+       })
+      (fetchurl {
+         url = "https://github.com/sstephenson/bats/archive/v${bats_version}.tar.gz";
+         sha256 = "1myqq56kzwqc7p3inxiv2wgc06kfy3rjf980s5wfw7k8y5j8s3a8";
+       })
+    ];
+
+  patches = [ ./CONDUCT.md_not_present_into_bats_release.patch ];
+
+  buildInputs = [ bash python ];
+
+  sourceRoot = "${name}";
+
+  preBuild = ''
+    patchShebangs test/make-auto     
+    cp VERSION VERSION.full
+    export PREFIX=$out
+    cp -a ../bats-${bats_version}/* test/bats.src/
+  '';
+
+  meta = {                                                                                   
+    description = "User-defined software stacks (UDSS) for high-performance computing (HPC) centers";
+    longDescription = ''
+      Charliecloud uses Linux user namespaces to run containers with no privileged operations or daemons and minimal configuration changes on center resources. This simple approach avoids most security risks while maintaining access to the performance and functionality already on offer.''; 
+    homepage = https://hpc.github.io/charliecloud;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = [ stdenv.lib.maintainers.bzizou ];
+    platforms = stdenv.lib.platforms.linux;
+  };                                                                                         
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d89ab305966f..dd0ccf24d8b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14479,6 +14479,8 @@ with pkgs;
     amdappsdk = amdappsdk28;
   };
 
+  charliecloud = callPackage ../applications/virtualization/charliecloud { };
+  
   chatzilla = callPackage ../applications/networking/irc/chatzilla { };
 
   chirp = callPackage ../applications/misc/chirp {
