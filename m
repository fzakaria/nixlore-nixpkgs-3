From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocker: init at 1.3.0
Date: Mon, 17 Apr 2017 13:31:22 +0000
Message-ID: <24966.patch.0171e66493d8@nixpkgs.nixlore.dev>
In-Reply-To: <24966@nixpkgs.nixlore.dev>
References: <24966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24966/commits/0171e66493d876fea2ca2853f9f5dd50aaa061d2
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/rocker/default.nix | 40 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +-
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/virtualization/rocker/default.nix

diff --git a/pkgs/tools/virtualization/rocker/default.nix b/pkgs/tools/virtualization/rocker/default.nix
new file mode 100644
index 000000000000..f1bf0d9fb651
--- /dev/null
+++ b/pkgs/tools/virtualization/rocker/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "1.3.0";
+  name = "rocker-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/grammarly/rocker/releases/download/${version}/rocker_linux_amd64.tar.gz";
+    sha256 = "0jcxphkarzicxif2virdr7d7kym0961ca5l59cxmaqxa46l6k5x0";
+  };
+
+  outputs = [ "out" "bin" ];
+  dontBuild = true;
+
+  unpackPhase = ''
+    tar xfz $src
+  '';
+
+  installPhase = ''
+    mkdir -p {$bin,$out}
+    mv rocker $bin/rocker
+    chmod +x $bin/rocker
+    ln -s $bin $out/bin
+
+    interpreter="$(echo ${stdenv.glibc.out}/lib/ld-linux*)"
+    patchelf --interpreter "$interpreter" "$bin/rocker"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Rocker breaks the limits of Dockerfile";
+    longDescription = ''
+      Rocker breaks the limits of Dockerfile.
+      It adds some crucial features that are missing while keeping Docker’s original design and idea.
+    '';
+    homepage = https://github.com/grammarly/rocker;
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.nequissimus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70172e9e102a..15844261060f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -491,6 +491,8 @@ with pkgs;
 
   ec2_ami_tools = callPackage ../tools/virtualization/ec2-ami-tools { };
 
+  rocker = callPackage ../tools/virtualization/rocker { };
+
   altermime = callPackage ../tools/networking/altermime {};
 
   amule = callPackage ../tools/networking/p2p/amule { };
@@ -771,7 +773,7 @@ with pkgs;
   cfdyndns = callPackage ../applications/networking/dyndns/cfdyndns { };
 
   ckbcomp = callPackage ../tools/X11/ckbcomp { };
-  
+
   clac = callPackage ../tools/misc/clac {};
 
   clasp = callPackage ../tools/misc/clasp { };
