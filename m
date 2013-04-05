From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] Add amdadl-sdk
Date: Fri, 05 Apr 2013 18:24:31 +0000
Message-ID: <450.patch.776a37c168eb@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/776a37c168eb082a4c7252c17df854bbf5fbdfb6
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdadl-sdk/default.nix | 43 ++++++++++++++++++++
 pkgs/lib/licenses.nix                        |  6 +++
 pkgs/top-level/all-packages.nix              |  1 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/misc/amdadl-sdk/default.nix

diff --git a/pkgs/development/misc/amdadl-sdk/default.nix b/pkgs/development/misc/amdadl-sdk/default.nix
new file mode 100644
index 000000000000..8b5271296ddf
--- /dev/null
+++ b/pkgs/development/misc/amdadl-sdk/default.nix
@@ -0,0 +1,43 @@
+{ fetchurl, stdenv, unzip }:
+
+stdenv.mkDerivation rec {
+  version = "4.0";
+  name = "amdadl-sdk-${version}";
+
+  src = fetchurl {
+    url = "http://download2-developer.amd.com/amd/GPU/zip/ADL_SDK_${version}.zip";
+    sha256 = "4265ee2f265b69cc39b61e10f79741c1d799f4edb71dce14a7d88509fbec0efa";
+  };
+
+  buildInputs = [ unzip ];
+
+  doCheck = false;
+
+  unpackPhase = ''
+    unzip $src
+  '';
+
+  buildPhase = ''
+    #Build adlutil
+    cd adlutil
+    gcc main.c -o adlutil -DLINUX -ldl -I ../include/ 
+    cd ..
+  '';
+
+  installPhase = ''
+    #Install SDK
+    mkdir -p $out/bin
+    cp -r include "$out/"
+    cp "adlutil/adlutil" "$out/bin/adlutil"
+
+    #Fix modes
+    chmod -R 755 "$out/bin/"
+  '';
+
+  meta = {
+    description = "API to access display driver functionality for ATI graphics cards";
+    homepage = http://developer.amd.com/tools/graphics-development/display-library-adl-sdk/;
+    license = stdenv.lib.licenses.amdadl;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/lib/licenses.nix b/pkgs/lib/licenses.nix
index 5b8eea9e70da..e50a674e6ba0 100644
--- a/pkgs/lib/licenses.nix
+++ b/pkgs/lib/licenses.nix
@@ -209,4 +209,10 @@
     fullName = "AMD License Agreement";
     url = "http://developer.amd.com/amd-license-agreement/";
   };
+
+  amdadl = {
+    shortName = "amd-adl";
+    fullName = "amd-adl license";
+    url = "http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/licenses/AMD-ADL?revision=1.1";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b387ca65316b..251575905768 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2998,6 +2998,7 @@ let
     });
 
   amdappsdk = callPackage ../development/misc/amdapp-sdk { };
+  amdadlsdk = callPackage ../development/misc/amdadl-sdk { };
 
 
   ### DEVELOPMENT / TOOLS
