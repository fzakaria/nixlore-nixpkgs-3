From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kube-dns: init at 1.14.2
Date: Sun, 02 Jul 2017 19:08:07 +0000
Message-ID: <27060.patch.6cf167a66a6a@nixpkgs.nixlore.dev>
In-Reply-To: <27060@nixpkgs.nixlore.dev>
References: <27060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27060/commits/6cf167a66a6ae36ea651f16d77e50350dd4db9cb
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes.nix |  2 +-
 .../networking/cluster/kubernetes/default.nix |  3 ++-
 .../networking/cluster/kubernetes/dns.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 4 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/kubernetes/dns.nix

diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
index e92b5180ba7e..458530f504b7 100644
--- a/nixos/modules/services/cluster/kubernetes.nix
+++ b/nixos/modules/services/cluster/kubernetes.nix
@@ -794,7 +794,7 @@ in {
         after = [ "kube-apiserver.service" ];
         serviceConfig = {
           Slice = "kubernetes.slice";
-          ExecStart = ''${cfg.package}/bin/kube-dns \
+          ExecStart = ''${cfg.package.dns}/bin/kube-dns \
             --kubecfg-file=${kubeconfig} \
             --dns-port=${toString cfg.dns.port} \
             --domain=${cfg.dns.domain} \
diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 961bd1e485de..a1900496ff06 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, removeReferencesTo
-, coreutils, go, go-bindata, iptables, rsync, which
+, coreutils, go, go-bindata, iptables, kube-dns, rsync, which
 , components ? [
     "cmd/kubeadm"
     "cmd/kubectl"
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ removeReferencesTo which go rsync go-bindata ];
 
   outputs = [ "out" "man" "pause" ];
+  passthru.dns = kube-dns;
 
   postPatch = ''
     substituteInPlace "hack/lib/golang.sh" --replace "_cgo" ""
diff --git a/pkgs/applications/networking/cluster/kubernetes/dns.nix b/pkgs/applications/networking/cluster/kubernetes/dns.nix
new file mode 100644
index 000000000000..0ef573f3d7bf
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kubernetes/dns.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "kube-dns-${version}";
+  version = "1.14.2";
+
+  goPackagePath = "k8s.io/dns";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes";
+    repo = "dns";
+    rev = "${version}";
+    sha256 = "0ap67hdmd6fa95aw0al920rnrr1abdd2cxd4ziaq1xclr2fjn632";
+  };
+
+  meta = with stdenv.lib; {
+    description = "DNS Server for Kubernetes Containers";
+    license = licenses.asl20;
+    homepage = http://kubernetes.io;
+    maintainers = with maintainers; [ offline lnl7 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3b82b4be0ae..c21d7c1d96b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14773,6 +14773,10 @@ with pkgs;
     go = go_1_7;
   };
 
+  kube-dns = callPackage ../applications/networking/cluster/kubernetes/dns.nix {
+    buildGoPackage = buildGo17Package;
+  };
+
   lame = callPackage ../development/libraries/lame { };
 
   larswm = callPackage ../applications/window-managers/larswm { };
