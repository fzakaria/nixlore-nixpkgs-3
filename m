From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: init at 1.0.0
Date: Wed, 11 Dec 2019 14:11:39 +0000
Message-ID: <75507.patch.3769e517e59b@nixpkgs.nixlore.dev>
In-Reply-To: <75507@nixpkgs.nixlore.dev>
References: <75507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75507/commits/3769e517e59b6bc0627ebf892f2301352e2c58ec
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/k3s/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k3s/default.nix

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
new file mode 100644
index 000000000000..0978701ecaba
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "k3s";
+  version = "1.0.0";
+
+  src = let
+    throwError = throw "Unsupported system ${stdenv.hostPlatform.system}";
+  in {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/rancher/k3s/releases/download/v${version}/k3s";
+      sha256 = "1abj0vmnsgfa753r1yv7pkxp0s0ms703ma8sfr6cbqnhp256byik";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/rancher/k3s/releases/download/v${version}/k3s-arm64";
+      sha256 = "01q6dmf3gi6dvh812wmdqay2wrn831s04dm9ax63k47jjy6nbig3";
+    };
+    armv7l-linux = fetchurl {
+      url = "https://github.com/rancher/k3s/releases/download/v${version}/k3s-armhf";
+      sha256 = "1p8ji85igkhhhvhkx2c1i5ji6rysn6ym9nzmhs64rcy410b1mk1h";
+    };
+  }.${stdenv.hostPlatform.system} or throwError;
+
+  preferLocalBuild = true;
+  dontUnpack = true;
+  installPhase = "install -Dm755 $src $out/bin/k3s";
+
+  meta = with stdenv.lib; {
+    description = "Lightweight Kubernetes. 5 less than k8s.";
+    homepage = https://k3s.io/;
+    license = licenses.asl20;
+    maintainers = [ maintainers.offline ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b0483568cbf..5fcd8e816cb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19674,6 +19674,8 @@ in
 
   kubeless = callPackage ../applications/networking/cluster/kubeless { };
 
+  k3s = callPackage ../applications/networking/cluster/k3s { };
+
   k9s = callPackage ../applications/networking/cluster/k9s { };
 
   fluxctl = callPackage ../applications/networking/cluster/fluxctl { };
