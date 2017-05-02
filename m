From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] kube-dns: 1.14.1
Date: Tue, 02 May 2017 05:08:25 +0000
Message-ID: <25426.patch.547509d81f60@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426/commits/547509d81f6047c139f065109e74bcc6ab76a33b
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubernetes/dns.nix     | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/kubernetes/dns.nix

diff --git a/pkgs/applications/networking/cluster/kubernetes/dns.nix b/pkgs/applications/networking/cluster/kubernetes/dns.nix
new file mode 100644
index 000000000000..3db9a5141d8a
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kubernetes/dns.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, go }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "kube-dns-${version}";
+  version = "1.14.1";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes";
+    repo = "dns";
+    rev = "${version}";
+    sha256 = "13l42wm2rcz1ina8hhhagbnck6f1gdbwj33dmnrr52pwi1xh52f7";
+  };
+
+  buildInputs = [ go ];
+
+  buildPhase = ''
+    export GOPATH="$(pwd)/.gopath"
+    mkdir $GOPATH
+    ln -s $(pwd)/vendor $GOPATH/src
+    mkdir $GOPATH/src/k8s.io/dns
+    ln -s $(pwd)/cmd $GOPATH/src/k8s.io/dns/cmd
+    ln -s $(pwd)/pkg $GOPATH/src/k8s.io/dns/pkg
+
+    # build only kube-dns, we do not need anything else
+    go build -o kube-dns ./cmd/kube-dns
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp kube-dns $out/bin
+  '';
+
+  meta = {
+    description = "Kubernetes DNS service";
+    license = licenses.asl20;
+    homepage = https://github.com/kubernetes/dns;
+    maintainers = with maintainers; [ matejc ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bae38f16f562..408581839ff5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15069,6 +15069,8 @@ with pkgs;
     go = go_1_7;
   };
 
+  kube-dns = callPackage ../applications/networking/cluster/kubernetes/dns.nix { };
+
   kupfer = callPackage ../applications/misc/kupfer { };
 
   lame = callPackage ../development/libraries/lame { };
