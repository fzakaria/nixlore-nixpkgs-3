From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyperstart: init at 1.0.0
Date: Sat, 23 Sep 2017 19:38:41 +0000
Message-ID: <29713.patch.824ee9a8dbce@nixpkgs.nixlore.dev>
In-Reply-To: <29713@nixpkgs.nixlore.dev>
References: <29713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29713/commits/824ee9a8dbce164d64f61a50e341f4e02f74c710
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/runv/hyperstart.nix        | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/virtualization/runv/hyperstart.nix

diff --git a/pkgs/applications/virtualization/runv/hyperstart.nix b/pkgs/applications/virtualization/runv/hyperstart.nix
new file mode 100644
index 000000000000..cb15f791ea11
--- /dev/null
+++ b/pkgs/applications/virtualization/runv/hyperstart.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub, autoconf, automake, cpio }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "hyperstart-${version}";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hyperhq";
+    repo = "hyperstart";
+    rev = "v${version}";
+    sha256 = "0caznq9c785zwqj4zj48ls60sy01imlc9mchdr9103jix5kc3hp5";
+  };
+
+
+  buildInputs = [ autoconf automake cpio ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -a build/kernel $out/
+    cp -a build/hyper-initrd.img $out/
+  '';
+
+  meta = {
+    homepage = https://github.com/hyperhq/hyperstart;
+    description = "The tiny Init service for HyperContainer";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bachp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56ede40d44ff..693b588b3a0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16183,6 +16183,7 @@ with pkgs;
 
   runc = callPackage ../applications/virtualization/runc {};
   runv = callPackage ../applications/virtualization/runv {};
+  hyperstart = callPackage ../applications/virtualization/runv/hyperstart.nix {};
 
   rxvt = callPackage ../applications/misc/rxvt { };
 
