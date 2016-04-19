From: "Tom Hinton" <tom.hinton@cse.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Patch virtinst to refer to ${libvirt}/bin/virsh
Date: Tue, 19 Apr 2016 09:06:18 +0000
Message-ID: <14818.patch.dba9ab46b4bc@nixpkgs.nixlore.dev>
In-Reply-To: <14818@nixpkgs.nixlore.dev>
References: <14818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14818/commits/dba9ab46b4bc1c6ba78d42f5ad3f53db64a7d192
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also amend to resolve virt-viewer from $PATH, as this is considered an
optional dependency by upstream (per the error messages).
---
 pkgs/applications/virtualization/virtinst/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtinst/default.nix b/pkgs/applications/virtualization/virtinst/default.nix
index 62b5bea47fa3..e2f52e94db9e 100644
--- a/pkgs/applications/virtualization/virtinst/default.nix
+++ b/pkgs/applications/virtualization/virtinst/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, intltool, libxml2Python, curl }:
+{ stdenv, fetchurl, pythonPackages, intltool, libxml2Python, curl, libvirt }:
 
 with stdenv.lib;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
       distutils_extra simplejson readline glanceclient cheetah lockfile httplib2
       # !!! should libvirt be a build-time dependency?  Note that
       # libxml2Python is a dependency of libvirt.py.
-      libvirt libxml2Python urlgrabber
+      pythonPackages.libvirt libxml2Python urlgrabber
     ];
 
   buildInputs =
@@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
   installPhase =
     ''
        python setup.py install --prefix="$out";
+       substituteInPlace "$out/bin/virt-install" \
+          --replace "/usr/bin/virsh" ${libvirt}/bin/virsh \
+          --replace "/usr/bin/virt-viewer" "virt-viewer"
+
        wrapPythonPrograms
     '';
 
