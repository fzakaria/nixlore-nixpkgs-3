From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "os-prober: init at 1.65"
Date: Sun, 25 Dec 2016 08:19:30 +0000
Message-ID: <21404.patch.41bdfa6ce87e@nixpkgs.nixlore.dev>
In-Reply-To: <21404@nixpkgs.nixlore.dev>
References: <21404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21404/commits/41bdfa6ce87e5300d625a838d066d083e499f556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/os-prober/default.nix | 77 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 2 files changed, 79 deletions(-)
 delete mode 100644 pkgs/tools/misc/os-prober/default.nix

diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
deleted file mode 100644
index 8d2f15734c54..000000000000
--- a/pkgs/tools/misc/os-prober/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ stdenv, fetchurl, makeWrapper, 
-systemd, # udevadm
-busybox, 
-coreutils, # os-prober desn't seem to work with pure busybox
-devicemapper, # lvs
-# optional dependencies
-cryptsetup ? null,
-libuuid ? null, # blkid and blockdev
-dmraid ? null,
-ntfs3g ? null
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.65";
-  name = "os-prober-${version}";
-  src = fetchurl {
-    url = "mirror://debian/pool/main/o/os-prober/os-prober_${version}.tar.xz";
-    sha256 = "c4a7661a52edae722f7e6bacb3f107cf7086cbe768275fadf5398d04360bfc84";
-  };
-
-  buildInputs = [ makeWrapper ];
-  installPhase = ''
-    # executables
-    mkdir -p $out/bin
-    mkdir -p $out/lib
-    mkdir -p $out/share
-    cp os-prober linux-boot-prober $out/bin
-    cp newns $out/lib
-    cp common.sh $out/share
-
-    # probes
-    case "${stdenv.system}" in
-        i686*|x86_64*) ARCH=x86;;
-        powerpc*) ARCH=powerpc;;
-        arm*) ARCH=arm;;
-        *) ARCH=other;;
-    esac;
-    for probes in os-probes os-probes/mounted os-probes/init linux-boot-probes linux-boot-probes/mounted; do
-      mkdir -p $out/lib/$probes;
-      cp $probes/common/* $out/lib/$probes;
-      if [ -e "$probes/$ARCH" ]; then
-        mkdir -p $out/lib/$probes
-        cp -r $probes/$ARCH/* $out/lib/$probes;
-      fi;
-    done
-    if [ $ARCH = "x86" ]; then
-        cp -r os-probes/mounted/powerpc/20macosx $out/lib/os-probes/mounted;
-    fi;
-  '';
-  postFixup = ''
-    for file in $(find $out  -type f ! -name newns) ; do
-      substituteInPlace $file \
-        --replace /usr/share/os-prober/ $out/share/ \
-        --replace /usr/lib/os-probes/ $out/lib/os-probes/ \
-        --replace /usr/lib/linux-boot-probes/ $out/lib/linux-boot-probes/ \
-        --replace /usr/lib/os-prober/ $out/lib/
-    done;
-    for file in $out/bin/*; do
-      wrapProgram $file \
-        --set LVM_SYSTEM_DIR ${devicemapper} \
-        --suffix PATH : "$out/bin${builtins.foldl' (x: y: x + ":" + y) "" (
-          map (x: (toString x) + "/bin") (
-            builtins.filter (x: x!=null)
-              [ devicemapper systemd coreutils cryptsetup libuuid dmraid ntfs3g busybox ]
-            )
-          )
-        }" \
-        --run "[ -d /var/lib/os-prober ] || mkdir /var/lib/os-prober"
-    done;
-  '';
-
-  meta = {
-    description = "Utility to detect other OSs on a set of drives";
-    homepage = http://packages.debian.org/source/sid/os-prober;
-    license = stdenv.lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b734eeb3deec..5c9d2907a074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2940,8 +2940,6 @@ in
 
   olsrd = callPackage ../tools/networking/olsrd { };
 
-  os-prober = callPackage ../tools/misc/os-prober {};
-
   ossec = callPackage ../tools/security/ossec {};
 
   ostree = callPackage ../tools/misc/ostree { };
