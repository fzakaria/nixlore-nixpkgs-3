From: "Kirill Strukov" <stkirik@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm3: init at 3.0.0
Date: Fri, 22 Nov 2019 12:21:55 +0000
Message-ID: <73916.patch.4cb8d7e40e7e@nixpkgs.nixlore.dev>
In-Reply-To: <73916@nixpkgs.nixlore.dev>
References: <73916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73916/commits/4cb8d7e40e7e4da425fd961a08aa30c8aa41adeb
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm3/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm3/default.nix

diff --git a/pkgs/applications/networking/cluster/helm3/default.nix b/pkgs/applications/networking/cluster/helm3/default.nix
new file mode 100644
index 000000000000..5ea87db18ce5
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm3/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  version = "3.0.0";
+  pname = "helm3";
+
+  src = fetchFromGitHub {
+    owner = "helm";
+    repo = "helm";
+    rev = "v${version}";
+    sha256 = "0gx5gmj1470q3gj8v043dmm31skf83p1ckzdcfzx8wdjlglsljrj";
+  };
+
+  modSha256 = "06599w4rvipb669vc5rj62k2kjakz2vmpp270carf204qbm5grk8";
+
+  goPackagePath = "helm.sh/helm/v3";
+  subPackages = [ "cmd/helm"];
+
+  #goDeps = ./deps.nix;
+
+  # Thsese are the original flags from the helm makefile
+  buildFlagsArray = ''
+    -ldflags=-X helm.sh/helm/v3/internal/version.Version=v${version} -X helm.sh/helm/v3/internal/version.GitTreeState=clean -X helm.sh/helm/v3/internal/version.BuildMetadata=
+    -w
+    -s
+  '';
+
+  preBuild = ''
+    # This is a hack(?) to flatten the dependency tree the same way glide or dep would
+    # Otherwise you'll get errors like
+    # have DeepCopyObject() "k8s.io/kubernetes/vendor/k8s.io/apimachinery/pkg/runtime".Object
+    # want DeepCopyObject() "k8s.io/apimachinery/pkg/runtime".Object
+    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/kubernetes/vendor
+    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/apiextensions-apiserver/vendor
+  ''; 
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/kubernetes/helm;
+    description = "A package manager for kubernetes";
+    license = licenses.asl20;
+    maintainers = [ maintainers.rlupton20 maintainers.edude03 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67a338e5a793..a531d22240a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19215,6 +19215,8 @@ in
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
 
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
+  
+  kubernetes-helm3 = callPackage ../applications/networking/cluster/helm3 { };
 
   kubetail = callPackage ../applications/networking/cluster/kubetail { } ;
 
