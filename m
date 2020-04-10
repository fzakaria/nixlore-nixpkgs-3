From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dell-command-configure: init at 4.2.0
Date: Fri, 10 Apr 2020 18:45:01 +0000
Message-ID: <84926.patch.3d3de0f68b31@nixpkgs.nixlore.dev>
In-Reply-To: <84926@nixpkgs.nixlore.dev>
References: <84926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926/commits/3d3de0f68b31245dfe43c975c24342af895da65e
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is, this matches how Dell Command Configure is distributed. If
openmanage/srvadmin were to be packaged for NixOS, it would be more
correct to pull srvadmin-hapi out and have it as a dependency, though I
haven't done any testing on whether dcc depends specifically on the
version it is distributed with. Latest version of srvadmin-hapi is 9.4.0

The deb and rpm packages additionally come with a systemd service to
preload some drivers, but when getting this to work, it was unnecessary
to get things to work. As this service works via a complex oneshot shell
script I opted to leave it out, but it might prove necessary for some
combinations of systems.

See:
DCC https://www.dell.com/support/article/us/en/19/sln311302/dell-command-configure
Documentation https://www.dell.com/support/home/us/en/dedhs1/product-support/product/command-configure-v4.2/docs
Openmanage http://linux.dell.com/repo/hardware/omsa.html
---
 .../system/dell-command-configure/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/system/dell-command-configure/default.nix

diff --git a/pkgs/tools/system/dell-command-configure/default.nix b/pkgs/tools/system/dell-command-configure/default.nix
new file mode 100644
index 000000000000..38ad7de7e893
--- /dev/null
+++ b/pkgs/tools/system/dell-command-configure/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, dpkg }:
+
+stdenv.mkDerivation rec {
+  pname = "dell-command-configure";
+  version = "4.2.0";
+
+  src = fetchurl {
+    url = "https://downloads.dell.com/FOLDER05519670M/1/command-configure_4.2.0-553.ubuntu16_amd64.tar.gz";
+    sha256 = "0bwmrgz335sm1mfh890pjylcqg30q98vmgazcc4vc45sj13fvry1";
+  };
+
+  buildInputs = [ dpkg ];
+  sourceRoot = pname;
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackPhase = ''
+    mkdir ${pname}
+    tar -C ${pname} -xzf ${src}
+    dpkg-deb -x ${pname}/command-configure_4.2.0-553.ubuntu16_amd64.deb ${pname}/command-configure
+    dpkg-deb -x ${pname}/srvadmin-hapi_9.3.0_amd64.deb ${pname}/srvadmin-hapi
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+
+    install -t $out/lib -m755 -v command-configure/opt/dell/dcc/libhapiintf.so
+    install -t $out/bin -m755 -v command-configure/opt/dell/dcc/cctk
+    install -t $out/bin -m755 -v srvadmin-hapi/opt/dell/srvadmin/sbin/dchcfg
+
+    for lib in $(find srvadmin-hapi/opt/dell/srvadmin/lib64 -type l); do
+        install -t $out/lib -m755 -v $lib
+    done
+
+    patchelf --set-rpath ${stdenv.cc.cc.lib}/lib:$out/lib $out/lib/libhapiintf.so
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath ${stdenv.cc.cc.lib}/lib:$out/lib $out/bin/cctk
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/lib $out/bin/dchcfg
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Configure BIOS settings on Dell laptops.";
+    homepage = "https://www.dell.com/support/article/us/en/19/sln311302/dell-command-configure";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ maxeaubrey ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57d1b5a87798..1949eae1f436 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -871,6 +871,8 @@ in
 
   cue = callPackage ../development/tools/cue { };
 
+  dell-command-configure = callPackage ../tools/system/dell-command-configure { };
+
   deltachat-electron = callPackage
     ../applications/networking/instant-messengers/deltachat-electron { };
 
