From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linkerd_edge: migrate to by-name
Date: Mon, 25 May 2026 16:34:29 +0000
Message-ID: <524092.patch.a224c97ec804@nixpkgs.nixlore.dev>
In-Reply-To: <524092@nixpkgs.nixlore.dev>
References: <524092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524092/commits/a224c97ec804de8486853b55e6723c7466f73df7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/linkerd/edge.nix       |  8 ---
 .../networking/cluster/linkerd/update-edge.sh | 33 ---------
 pkgs/by-name/li/linkerd_edge/package.nix      | 68 +++++++++++++++++++
 pkgs/by-name/li/linkerd_edge/update-edge.sh   | 33 +++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 101 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/linkerd/edge.nix
 delete mode 100755 pkgs/applications/networking/cluster/linkerd/update-edge.sh
 create mode 100644 pkgs/by-name/li/linkerd_edge/package.nix
 create mode 100755 pkgs/by-name/li/linkerd_edge/update-edge.sh

diff --git a/pkgs/applications/networking/cluster/linkerd/edge.nix b/pkgs/applications/networking/cluster/linkerd/edge.nix
deleted file mode 100644
index e44f9b9be189..000000000000
--- a/pkgs/applications/networking/cluster/linkerd/edge.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-(callPackage ./generic.nix { }) {
-  channel = "edge";
-  version = "25.7.4";
-  sha256 = "19s32frf6ymfv88zvinakqh23yp7zlcj6dcyzlkkviayf4gk270x";
-  vendorHash = "sha256-6cUWeJA0nxUMd+mrrHccPu9slebwZGUR0yGxev3k4ls=";
-}
diff --git a/pkgs/applications/networking/cluster/linkerd/update-edge.sh b/pkgs/applications/networking/cluster/linkerd/update-edge.sh
deleted file mode 100755
index f9d9569b3812..000000000000
--- a/pkgs/applications/networking/cluster/linkerd/update-edge.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused jq
-
-set -x -eu -o pipefail
-
-cd $(dirname "$0")
-
-VERSION=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
-    --silent https://api.github.com/repos/linkerd/linkerd2/releases | \
-    jq 'map(.tag_name)' | grep -v -e '-rc' | grep edge | sed 's/["|,| ]//g' | sed 's/edge-//' | sort -V -r | head -n1)
-
-SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/edge-${VERSION}.tar.gz)
-
-setKV () {
-    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./edge.nix
-}
-
-setKV version ${VERSION}
-setKV sha256 ${SHA256}
-setKV vendorHash "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=" # Necessary to force clean build.
-
-cd ../../../../../
-set +e
-VENDOR_HASH=$(nix-build --no-out-link -A linkerd_edge 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
-set -e
-cd - > /dev/null
-
-if [ -n "${VENDOR_HASH:-}" ]; then
-    setKV vendorHash ${VENDOR_HASH}
-else
-    echo "Update failed. VENDOR_HASH is empty."
-    exit 1
-fi
diff --git a/pkgs/by-name/li/linkerd_edge/package.nix b/pkgs/by-name/li/linkerd_edge/package.nix
new file mode 100644
index 000000000000..7ae5d652409e
--- /dev/null
+++ b/pkgs/by-name/li/linkerd_edge/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "linkerd-edge";
+  version = "25.7.4";
+  vendorHash = "sha256-6cUWeJA0nxUMd+mrrHccPu9slebwZGUR0yGxev3k4ls=";
+
+  src = fetchFromGitHub {
+    owner = "linkerd";
+    repo = "linkerd2";
+    rev = "edge-${version}";
+    sha256 = "19s32frf6ymfv88zvinakqh23yp7zlcj6dcyzlkkviayf4gk270x";
+  };
+
+  subPackages = [ "cli" ];
+
+  preBuild = ''
+    env GOFLAGS="" go generate ./pkg/charts/static
+    env GOFLAGS="" go generate ./jaeger/static
+    env GOFLAGS="" go generate ./multicluster/static
+    env GOFLAGS="" go generate ./viz/static
+  '';
+
+  tags = [
+    "prod"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/linkerd/linkerd2/pkg/version.Version=${src.rev}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/linkerd
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd linkerd \
+      --bash <($out/bin/linkerd completion bash) \
+      --zsh <($out/bin/linkerd completion zsh) \
+      --fish <($out/bin/linkerd completion fish)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/linkerd version --client | grep ${src.rev} > /dev/null
+  '';
+
+  passthru.updateScript = (./. + "/update-edge.sh");
+
+  meta = {
+    description = "Simple Kubernetes service mesh that improves security, observability and reliability";
+    mainProgram = "linkerd";
+    downloadPage = "https://github.com/linkerd/linkerd2/";
+    homepage = "https://linkerd.io/";
+    license = lib.licenses.asl20;
+    maintainers = [
+    ];
+  };
+}
diff --git a/pkgs/by-name/li/linkerd_edge/update-edge.sh b/pkgs/by-name/li/linkerd_edge/update-edge.sh
new file mode 100755
index 000000000000..f9d9569b3812
--- /dev/null
+++ b/pkgs/by-name/li/linkerd_edge/update-edge.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq
+
+set -x -eu -o pipefail
+
+cd $(dirname "$0")
+
+VERSION=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
+    --silent https://api.github.com/repos/linkerd/linkerd2/releases | \
+    jq 'map(.tag_name)' | grep -v -e '-rc' | grep edge | sed 's/["|,| ]//g' | sed 's/edge-//' | sort -V -r | head -n1)
+
+SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/edge-${VERSION}.tar.gz)
+
+setKV () {
+    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./edge.nix
+}
+
+setKV version ${VERSION}
+setKV sha256 ${SHA256}
+setKV vendorHash "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=" # Necessary to force clean build.
+
+cd ../../../../../
+set +e
+VENDOR_HASH=$(nix-build --no-out-link -A linkerd_edge 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
+set -e
+cd - > /dev/null
+
+if [ -n "${VENDOR_HASH:-}" ]; then
+    setKV vendorHash ${VENDOR_HASH}
+else
+    echo "Update failed. VENDOR_HASH is empty."
+    exit 1
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..fd2794918397 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7967,7 +7967,6 @@ with pkgs;
   kubectl-convert = kubectl.convert;
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
-  linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
