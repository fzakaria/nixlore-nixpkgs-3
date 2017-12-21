From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Thu, 21 Dec 2017 10:36:09 +0000
Message-ID: <32900.c353317730@nixpkgs.nixlore.dev>
In-Reply-To: <32900@nixpkgs.nixlore.dev>
References: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900#issuecomment-353317730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit further. The following is sufficient to build an RPM, although the tests fail. For `libsodium-devel` `epel` is used, but we should find another source because they do not keep their releases. We need to add a `preBuild` hook to enable `scl`.
```
running test tests/run.sh... [FAIL]
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /tmp/nix-test/store
    + rm -rf /tmp/nix-test/store
    + mkdir /tmp/nix-test/store
    + rm -rf /tmp/nix-test/var/nix
    + mkdir /tmp/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/tmp/nix-test/var/nix/profiles
    + rm -rf /tmp/nix-test/var/nix/profiles
    + clearCache
    + rm -rf /tmp/nix-test/binary-cache
    + nix run -f run.nix hello -c hello
    + grep 'Hello World'
    Hello World from /tmp/nix-test/store/x310dgwjr86plkj7zplv4cfk8iwajf5d-hello/bin/hello
    + grep 'Hello NixOS'
    + nix run -f run.nix hello -c hello NixOS
    Hello NixOS from /tmp/nix-test/store/x310dgwjr86plkj7zplv4cfk8iwajf5d-hello/bin/hello
    ++ uname
    + [[ Linux = Linux ]]
    + chmod -R u+w /tmp/nix-test/store0
    + rm -rf /tmp/nix-test/store0
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /tmp/nix-test/store
    + rm -rf /tmp/nix-test/store
    + mkdir /tmp/nix-test/store
    + rm -rf /tmp/nix-test/var/nix
    + mkdir /tmp/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/tmp/nix-test/var/nix/profiles
    + rm -rf /tmp/nix-test/var/nix/profiles
    ++ nix eval --raw -f run.nix hello
    + path=/tmp/nix-test/store/x310dgwjr86plkj7zplv4cfk8iwajf5d-hello
    + grep 'Hello World'
    + nix run --sandbox-build-dir /build-tmp --sandbox-paths '/nix? /bin? /lib? /usr?' --store /tmp/nix-test/store0 -f run.nix hello -c hello
    builder for '/tmp/nix-test/store/dj7jgxsbbxwiwgnbzapqflp6cxdljbrg-hello.drv' failed with exit code 1; last 1 log lines:
      while setting up the build environment: executing '/usr/bin/bash': No such file or directory
    error: build of '/tmp/nix-test/store/dj7jgxsbbxwiwgnbzapqflp6cxdljbrg-hello.drv' failed
1 out of 46 tests failed 
make: *** [installcheck] Error 1
[ 5840.061612] reboot: Power down
builder for '/nix/store/fav7649yb4p1la8hh9in2cj7qcx6if34-nix-rpm-centos-7.4-x86_64-1.12pre1234.abcdef.drv' failed with exit code 2
error: build of '/nix/store/fav7649yb4p1la8hh9in2cj7qcx6if34-nix-rpm-centos-7.4-x86_64-1.12pre1234.abcdef.drv' failed
```


# Nixpkgs
```diff
diff --git a/pkgs/build-support/release/rpm-build.nix b/pkgs/build-support/release/rpm-build.nix
index 194bbc60534..17e9c0ad4e8 100644
--- a/pkgs/build-support/release/rpm-build.nix
+++ b/pkgs/build-support/release/rpm-build.nix
@@ -13,7 +13,7 @@ vmTools.buildRPM (
   {
     name = name + "-" + diskImage.name + (if src ? version then "-" + src.version else "");
 
-    preBuild = ''
+    preBuild = (args.preBuild or '''') + ''
       . ${./functions.sh}
       propagateImageName
       src=$(findTarball $src)
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index e31f513c666..08bf2a03042 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1303,17 +1303,43 @@ rec {
       packages = commonCentOSPackages ++ [ "procps-ng" ];
     };
 
-    centos74x86_64 = rec {
+    centos74x86_64 = let
+      # N.B. Switch to vault.centos.org when the next release comes out
+      lists = [
+        # Base package list
+        rec {
+          urlPrefix = http://mirror.centos.org/centos-7/7.4.1708/os/x86_64;
+          packagesList = fetchurl {
+            url = "${urlPrefix}/repodata/b686d3a0f337323e656d9387b9a76ce6808b26255fc3a138b1a87d3b1cb95ed5-primary.xml.gz";
+            sha256 = "1mayp4f3nzd8n4wa3hsz4lk8p076djkvk1wkdmjkwcipyfhd71mn";
+          };
+        }
+        # For libsodium-devel
+        rec {
+          urlPrefix = http://dl.fedoraproject.org/pub/epel/7/x86_64;
+          packagesList = fetchurl {
+            url = "${urlPrefix}/repodata/97f4964898c2bc8216c62151be9e0d676409358514507084982259f857a61ca7-primary.xml.gz";
+            sha256 = "19qwlrbzhn92k2270l0lhlshjr371ngbwl91qqb85g62k149dx4p";
+          };
+        }
+        # For devtoolset-7-gcc
+        rec {
+          urlPrefix = http://mirror.centos.org/centos-7/7.4.1708/sclo/x86_64/rh/;
+          packagesList = fetchurl {
+            url = "${urlPrefix}/repodata/8006a42e70d08cc899cb37da41d0d72bce2af6461de1c1cfb6536b046fd260c8-primary.xml.gz";
+            sha256 = "1j30s9ph8ssknv7w3q8x8vv2mkibsz843niprfcwi36hf0pa81l0";
+          };
+        }
+      ];
+      urlPrefixes = lib.catAttrs "urlPrefix" lists;
+      packagesLists = lib.catAttrs "packagesList" lists;
+    in rec {
       name = "centos-7.4-x86_64";
       fullName = "CentOS 7.4 (x86_64)";
-      # N.B. Switch to vault.centos.org when the next release comes out
-      urlPrefix = http://mirror.centos.org/centos-7/7.4.1708/os/x86_64;
-      packagesList = fetchurl {
-        url = "${urlPrefix}/repodata/b686d3a0f337323e656d9387b9a76ce6808b26255fc3a138b1a87d3b1cb95ed5-primary.xml.gz";
-        sha256 = "1mayp4f3nzd8n4wa3hsz4lk8p076djkvk1wkdmjkwcipyfhd71mn";
-      };
+      inherit urlPrefixes;
+      inherit packagesLists;
       archs = ["noarch" "x86_64"];
-      packages = commonCentOSPackages ++ [ "procps-ng" ];
+      packages = commonCentOSPackages ++ [ "procps-ng" "libsodium-devel" "devtoolset-7-gcc-c++" ];
     };
   };

```

# Nix
```diff
diff --git a/release.nix b/release.nix
index 16d635a4..208ccadf 100644
--- a/release.nix
+++ b/release.nix
@@ -205,6 +205,7 @@ let
     rpm_fedora25i386 = makeRPM_i686 (diskImageFuns: diskImageFuns.fedora25i386) [ "libsodium-devel" ];
     rpm_fedora25x86_64 = makeRPM_x86_64 (diskImageFunsFun: diskImageFunsFun.fedora25x86_64) [ "libsodium-devel" ];
 
+    rpm_centos74x86_64 = makeRPM_x86_64 (diskImageFunsFun: diskImageFunsFun.centos74x86_64) [ "libsodium-devel" ];
 
     #deb_debian8i386 = makeDeb_i686 (diskImageFuns: diskImageFuns.debian8i386) [ "libsodium-dev" ] [ "libsodium13" ];
     #deb_debian8x86_64 = makeDeb_x86_64 (diskImageFunsFun: diskImageFunsFun.debian8x86_64) [ "libsodium-dev" ] [ "libsodium13" ];
@@ -325,6 +326,10 @@ let
         su -c 'bash -l -c "nix-build --option use-substitutes false --no-out-link tests/dependencies.nix"' alice
         umount /nix/store
       '';
+
+      preBuild = ''
+        source /opt/rh/devtoolset-7/enable
+      '';
     };
 
 
``
