From: "Denis Redozubov" <denis.redozubov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubernetes-helm: 3.1.1 -> 3.1.1 and 2.16.3
Date: Mon, 23 Mar 2020 14:48:07 +0000
Message-ID: <83219.patch.9b61706ef4b4@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219/commits/9b61706ef4b4c6c26e137ceda492711cb54f0420
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* split kubernetes helm to kubernetes-helm2 and kubernetes-helm3
* default kubernetes-helm to kubernetes-helm3 for compatibility
---
 .../networking/cluster/helm/default.nix       | 31 -------------------
 .../networking/cluster/helm2/default.nix      | 31 +++++++++++++++++++
 .../networking/cluster/helm3/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++-
 4 files changed, 67 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/helm/default.nix
 create mode 100644 pkgs/applications/networking/cluster/helm2/default.nix
 create mode 100644 pkgs/applications/networking/cluster/helm3/default.nix

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
deleted file mode 100644
index aee162ba6f22..000000000000
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "helm";
-  version = "3.1.2";
-
-  src = fetchFromGitHub {
-    owner = "helm";
-    repo = "helm";
-    rev = "v${version}";
-    sha256 = "0pg5cwgyfb4isy2fn233kj3bdn0i8qqp90yzix0khs5maalpnrk1";
-  };
-  modSha256 = "0618zzi4x37ahsrazsr82anghhfva8yaryzb3p5d737p3ixbiyv8";
-
-  subPackages = [ "cmd/helm" ];
-  buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = ''
-    $out/bin/helm completion bash > helm.bash
-    $out/bin/helm completion zsh > helm.zsh
-    installShellCompletion helm.{bash,zsh}
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/kubernetes/helm";
-    description = "A package manager for kubernetes";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
new file mode 100644
index 000000000000..6b07c7b0dd74
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm2/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "helm";
+  version = "2.16.3";
+
+  src = fetchFromGitHub {
+    owner = "helm";
+    repo = "helm";
+    rev = "v${version}";
+    sha256 = "16hbwmgq14g28r9s0ipnpiqlppyh57yrcqcspmj05vrf9jsg5vwj";
+  };
+  modSha256 = "0618zzi4x37ahsrazsr82anghhfva8yaryzb3p5d737p3ixbiyv8";
+
+  subPackages = [ "cmd/helm" ];
+  buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    $out/bin/helm completion bash > helm.bash
+    $out/bin/helm completion zsh > helm.zsh
+    installShellCompletion helm.{bash,zsh}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/kubernetes/helm;
+    description = "A package manager for kubernetes";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman ];
+  };
+}
diff --git a/pkgs/applications/networking/cluster/helm3/default.nix b/pkgs/applications/networking/cluster/helm3/default.nix
new file mode 100644
index 000000000000..aee162ba6f22
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm3/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "helm";
+  version = "3.1.2";
+
+  src = fetchFromGitHub {
+    owner = "helm";
+    repo = "helm";
+    rev = "v${version}";
+    sha256 = "0pg5cwgyfb4isy2fn233kj3bdn0i8qqp90yzix0khs5maalpnrk1";
+  };
+  modSha256 = "0618zzi4x37ahsrazsr82anghhfva8yaryzb3p5d737p3ixbiyv8";
+
+  subPackages = [ "cmd/helm" ];
+  buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    $out/bin/helm completion bash > helm.bash
+    $out/bin/helm completion zsh > helm.zsh
+    installShellCompletion helm.{bash,zsh}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/kubernetes/helm";
+    description = "A package manager for kubernetes";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a3e8d97742..1073011c3088 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20249,7 +20249,11 @@ in
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
 
-  kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
+  kubernetes-helm = kubernetes-helm3;
+
+  kubernetes-helm2 = callPackage ../applications/networking/cluster/helm2 { };
+
+  kubernetes-helm3 = callPackage ../applications/networking/cluster/helm3 { };
 
   kubetail = callPackage ../applications/networking/cluster/kubetail { } ;
 
