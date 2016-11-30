From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: init at 0.12.2
Date: Wed, 30 Nov 2016 18:11:50 +0000
Message-ID: <20819.patch.660e3e59dc98@nixpkgs.nixlore.dev>
In-Reply-To: <20819@nixpkgs.nixlore.dev>
References: <20819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20819/commits/660e3e59dc98702adeb43ea9dd708e54d938aa72
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minikube/default.nix | 53 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/minikube/default.nix

diff --git a/pkgs/development/tools/minikube/default.nix b/pkgs/development/tools/minikube/default.nix
new file mode 100644
index 000000000000..8deb5a076c96
--- /dev/null
+++ b/pkgs/development/tools/minikube/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, go-bindata }:
+
+let
+  version = "0.12.2";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "kubernetes";
+    repo = "minikube";
+    sha256 = "18zif97qd10w4ps55pwfpc5fkgrprs5j01b0rv5yjwjkzakdcrdy";
+  };
+
+  localkube = buildGoPackage {
+    inherit src;
+
+    name = "localkube-${version}";
+    goPackagePath = "k8s.io/minikube";
+    subPackages = ["cmd/localkube"];
+
+    buildInputs = [stdenv.glibc.static];
+
+    buildFlagsArray = ''
+      -ldflags=
+        -extldflags "-static"
+    '';
+  };
+
+in buildGoPackage {
+  name = "minikube-${version}";
+
+  inherit src;
+
+  goPackagePath = "k8s.io/minikube";
+  subPackages = ["cmd/minikube"];
+
+  buildInputs = [go-bindata];
+
+  preBuild = ''
+    (cd go/src/k8s.io/minikube && mkdir out && cp ${localkube.bin}/bin/localkube ./out/localkube &&
+     go-bindata -nomemcopy -o pkg/minikube/assets/assets.go -pkg assets ./out/localkube deploy/addons)
+  '';
+
+  postInstall = ''
+    cp ${localkube.bin}/bin/localkube $bin/bin/localkube
+  '';
+
+  meta = with lib; {
+    description = "Run Kubernetes locally";
+    license = licenses.asl20;
+    homepage = https://github.com/kubernetes/minikube;
+    maintainers = with maintainers; [offline];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 816fa30d4c32..410609e03409 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -928,6 +928,8 @@ in
 
   meson = callPackage ../development/tools/build-managers/meson { };
 
+  minikube = callPackage ../development/tools/minikube { };
+
   mp3fs = callPackage ../tools/filesystems/mp3fs { };
 
   mpdcron = callPackage ../tools/audio/mpdcron { };
