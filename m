From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dtapi: init at 2020.08.0
Date: Mon, 20 Jan 2020 20:18:00 +0000
Message-ID: <78131.patch.adf495a03b26@nixpkgs.nixlore.dev>
In-Reply-To: <78131@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131/commits/adf495a03b26c702f259dfa99fcbf59e84eb9de3
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dtapi/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/dtapi/default.nix

diff --git a/pkgs/development/libraries/dtapi/default.nix b/pkgs/development/libraries/dtapi/default.nix
new file mode 100644
index 000000000000..2af38118350a
--- /dev/null
+++ b/pkgs/development/libraries/dtapi/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "dtapi";
+  version = "2020.08.0";
+
+  src = fetchurl {
+    url = "https://www.dektec.com/products/SDK/DTAPI/Downloads/LinuxSDK_v${version}.tar.gz";
+    sha256 = "jjO5PWzlDd4gsv1+bpQcawTU1srkJwxXnbscIcwoB2s=";
+  };
+
+  postPatch = ''
+    substituteInPlace DTAPI/Include/DTAPI.h --replace /usr/include/ ""
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp License $out
+    cd DTAPI
+    cp -r Include/ Lib/ $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Dektec DTAPI for PCI, PCI Express cards and USB devices";
+    homepage = "https://www.dektec.com/downloads/SDK/";
+    license = with licenses; [ unfreeRedistributable ];
+    maintainers = with maintainers; [ Scriptkiddi ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b9a206e1803..32e5ff8e9dc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3427,6 +3427,8 @@ in
 
   buildEmscriptenPackage = callPackage ../development/em-modules/generic { };
 
+  dtapi = callPackage ../development/libraries/dtapi { };
+
   carp = callPackage ../development/compilers/carp { };
 
   cholmod-extra = callPackage ../development/libraries/science/math/cholmod-extra { };
