From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixops: make it overridable
Date: Tue, 05 Jun 2018 02:05:03 +0000
Message-ID: <41472.patch.ece53b56f6eb@nixpkgs.nixlore.dev>
In-Reply-To: <41472@nixpkgs.nixlore.dev>
References: <41472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41472/commits/ece53b56f6ebd2a4b512442bd848fb3b4296d614
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When overriding the src attribute of nixops I would end up with:
'nixops-_version_-py2-none-any.whl is not a valid wheel filename'.

One workaround is https://github.com/grahamc/network/blob/master/shell.nix#L14
It appears that nixops/release.nix has its own nix package. A better solution might
be to move these changes back to nixpkgs.
---
 .../package-management/nixops/default.nix     | 73 ++++++++++++++++++-
 .../package-management/nixops/generic.nix     | 51 -------------
 pkgs/top-level/all-packages.nix               | 10 ++-
 3 files changed, 78 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nixops/generic.nix

diff --git a/pkgs/tools/package-management/nixops/default.nix b/pkgs/tools/package-management/nixops/default.nix
index ec82115087b7..d7035899b364 100644
--- a/pkgs/tools/package-management/nixops/default.nix
+++ b/pkgs/tools/package-management/nixops/default.nix
@@ -1,9 +1,76 @@
-{ callPackage, fetchurl }:
+{ lib, buildPythonApplication, fetchurl, libxslt, docbook5_xsl, openssh
+, prettytable, boto, boto3, hetzner, libcloud, azure-storage, azure-mgmt-compute, azure-mgmt-network, azure-mgmt-resource, azure-mgmt-storage, adal, libvirt, pysqlite, datadog, digital-ocean
+, nose, coverage
+, cacert
+, enableDoc ? false
+}:
 
-callPackage ./generic.nix (rec {
+buildPythonApplication rec {
+  pname = "nixops";
   version = "1.6";
+
   src = fetchurl {
     url = "http://nixos.org/releases/nixops/nixops-${version}/nixops-${version}.tar.bz2";
     sha256 = "0f8ql1a9maf9swl8q054b1haxqckdn78p2xgpwl7paxc98l67i7x";
   };
-})
+
+  postPatch = ''
+    for i in scripts/nixops setup.py doc/manual/manual.xml; do
+      substituteInPlace $i --subst-var-by version ${version}
+    done
+  '';
+
+
+  buildInputs = lib.optionals enableDoc [ libxslt docbook5_xsl ];
+
+  pythonPath = [
+    prettytable
+      boto
+      boto3
+      hetzner
+      libcloud
+      azure-storage
+      azure-mgmt-compute
+      azure-mgmt-network
+      azure-mgmt-resource
+      azure-mgmt-storage
+      adal
+      # Go back to sqlite once Python 2.7.13 is released
+      pysqlite
+      datadog
+      digital-ocean
+      libvirt
+    ];
+
+  checkInputs = [ nose coverage ];
+
+  doCheck = true;
+
+  # Needed by libcloud during tests
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  shellHook = ''
+    export PYTHONPATH=$(pwd):$PYTHONPATH
+    export PATH=$(pwd)/scripts:${openssh}/bin:$PATH
+  '';
+
+  postInstall = lib.optionalString enableDoc ''
+    make -C doc/manual install nixops.1 docbookxsl=${docbook5_xsl}/xml/xsl/docbook \
+      docdir=$out/share/doc/nixops mandir=$out/share/man
+    ''
+    + ''
+    mkdir -p $out/share/nix/nixops
+    cp -av "nix/"* $out/share/nix/nixops
+
+    # Add openssh to nixops' PATH. On some platforms, e.g. CentOS and RHEL
+    # the version of openssh is causing errors when have big networks (40+)
+    wrapProgram $out/bin/nixops --prefix PATH : "${openssh}/bin"
+  '';
+
+  meta = {
+    homepage = https://github.com/NixOS/nixops;
+    description = "NixOS cloud provisioning and deployment tool";
+    maintainers = with lib.maintainers; [ eelco rob domenkozar ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/package-management/nixops/generic.nix b/pkgs/tools/package-management/nixops/generic.nix
deleted file mode 100644
index f392e0f50ed1..000000000000
--- a/pkgs/tools/package-management/nixops/generic.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, python2Packages, fetchurl, libxslt, docbook5_xsl, openssh
-# version args
-, src, version
-}:
-
-python2Packages.buildPythonApplication {
-  name = "nixops-${version}";
-  inherit version src;
-
-  buildInputs = [ libxslt ];
-
-  pythonPath = with python2Packages;
-    [ prettytable
-      boto
-      boto3
-      hetzner
-      libcloud
-      azure-storage
-      azure-mgmt-compute
-      azure-mgmt-network
-      azure-mgmt-resource
-      azure-mgmt-storage
-      adal
-      # Go back to sqlite once Python 2.7.13 is released
-      pysqlite
-      datadog
-      digital-ocean
-      libvirt
-    ];
-
-  doCheck = false;
-
-  postInstall = ''
-    make -C doc/manual install nixops.1 docbookxsl=${docbook5_xsl}/xml/xsl/docbook \
-      docdir=$out/share/doc/nixops mandir=$out/share/man
-
-    mkdir -p $out/share/nix/nixops
-    cp -av "nix/"* $out/share/nix/nixops
-
-    # Add openssh to nixops' PATH. On some platforms, e.g. CentOS and RHEL
-    # the version of openssh is causing errors when have big networks (40+)
-    wrapProgram $out/bin/nixops --prefix PATH : "${openssh}/bin"
-  '';
-
-  meta = {
-    homepage = https://github.com/NixOS/nixops;
-    description = "NixOS cloud provisioning and deployment tool";
-    maintainers = with lib.maintainers; [ eelco rob domenkozar ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae5da9a8a622..34e1477f1b8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20925,9 +20925,15 @@ with pkgs;
     nixStable
     nixUnstable;
 
-  nixops = callPackage ../tools/package-management/nixops { };
+  nixops = pythonPackages.callPackage ../tools/package-management/nixops { };
 
-  nixopsUnstable = lowPrio (callPackage ../tools/package-management/nixops/unstable.nix { });
+  nixopsUnstable = lowPrio (nixops.overrideAttrs( oa: rec {
+    version = "1.6.1pre2622_f10999a";
+    src = fetchurl {
+      url = "https://hydra.nixos.org/build/73716350/download/2/nixops-${version}.tar.bz2";
+      sha256 = "08886b6vxhjc3cp0ikxp920zap7wp6r92763fp785rvxrmb00rbd";
+    };
+  }));
 
   nixops-dns = callPackage ../tools/package-management/nixops/nixops-dns.nix { };
 
