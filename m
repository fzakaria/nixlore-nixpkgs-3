From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linkerd: migrate to by-name
Date: Mon, 25 May 2026 16:34:31 +0000
Message-ID: <524092.patch.170eaae1c30f@nixpkgs.nixlore.dev>
In-Reply-To: <524092@nixpkgs.nixlore.dev>
References: <524092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524092/commits/170eaae1c30f50f226c9616b6feb3be368f24445
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/linkerd/default.nix    |  8 --
 .../networking/cluster/linkerd/generic.nix    | 74 -------------------
 .../cluster/linkerd/update-stable.sh          | 33 ---------
 pkgs/by-name/li/linkerd/package.nix           | 68 +++++++++++++++++
 pkgs/by-name/li/linkerd/update-stable.sh      | 33 +++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 6 files changed, 101 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/linkerd/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/linkerd/generic.nix
 delete mode 100755 pkgs/applications/networking/cluster/linkerd/update-stable.sh
 create mode 100644 pkgs/by-name/li/linkerd/package.nix
 create mode 100755 pkgs/by-name/li/linkerd/update-stable.sh

diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
deleted file mode 100644
index 0a80fd2bac2d..000000000000
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-(callPackage ./generic.nix { }) {
-  channel = "stable";
-  version = "2.14.9";
-  sha256 = "135x5q0a8knckbjkag2xqcr76zy49i57zf2hlsa70iknynq33ys7";
-  vendorHash = "sha256-bGl8IZppwLDS6cRO4HmflwIOhH3rOhE/9slJATe+onI=";
-}
diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
deleted file mode 100644
index 7df69dabc1e2..000000000000
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildGoModule,
-  installShellFiles,
-}:
-
-{
-  channel,
-  version,
-  sha256,
-  vendorHash,
-}:
-
-buildGoModule rec {
-  pname = "linkerd-${channel}";
-  inherit version vendorHash;
-
-  src = fetchFromGitHub {
-    owner = "linkerd";
-    repo = "linkerd2";
-    rev = "${channel}-${version}";
-    inherit sha256;
-  };
-
-  subPackages = [ "cli" ];
-
-  preBuild = ''
-    env GOFLAGS="" go generate ./pkg/charts/static
-    env GOFLAGS="" go generate ./jaeger/static
-    env GOFLAGS="" go generate ./multicluster/static
-    env GOFLAGS="" go generate ./viz/static
-  '';
-
-  tags = [
-    "prod"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/linkerd/linkerd2/pkg/version.Version=${src.rev}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    mv $out/bin/cli $out/bin/linkerd
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd linkerd \
-      --bash <($out/bin/linkerd completion bash) \
-      --zsh <($out/bin/linkerd completion zsh) \
-      --fish <($out/bin/linkerd completion fish)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/linkerd version --client | grep ${src.rev} > /dev/null
-  '';
-
-  passthru.updateScript = (./. + "/update-${channel}.sh");
-
-  meta = {
-    description = "Simple Kubernetes service mesh that improves security, observability and reliability";
-    mainProgram = "linkerd";
-    downloadPage = "https://github.com/linkerd/linkerd2/";
-    homepage = "https://linkerd.io/";
-    license = lib.licenses.asl20;
-    maintainers = [
-    ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/linkerd/update-stable.sh b/pkgs/applications/networking/cluster/linkerd/update-stable.sh
deleted file mode 100755
index 8643262ec3ad..000000000000
--- a/pkgs/applications/networking/cluster/linkerd/update-stable.sh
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
-    jq 'map(.tag_name)' | grep -v -e '-rc' | grep stable | sed 's/["|,| ]//g' | sed 's/stable-//' | sort -V -r | head -n1)
-
-SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/stable-${VERSION}.tar.gz)
-
-setKV () {
-  sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
-}
-
-setKV version ${VERSION}
-setKV sha256 ${SHA256}
-setKV vendorHash "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=" # Necessary to force clean build.
-
-cd ../../../../../
-set +e
-VENDOR_HASH=$(nix-build --no-out-link -A linkerd 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
-set -e
-cd - > /dev/null
-
-if [ -n "${VENDOR_HASH:-}" ]; then
-  setKV vendorHash ${VENDOR_HASH}
-else
-  echo "Update failed. VENDOR_HASH is empty."
-  exit 1
-fi
diff --git a/pkgs/by-name/li/linkerd/package.nix b/pkgs/by-name/li/linkerd/package.nix
new file mode 100644
index 000000000000..f2cc5bd1a4a4
--- /dev/null
+++ b/pkgs/by-name/li/linkerd/package.nix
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
+  pname = "linkerd-stable";
+  version = "2.14.9";
+  vendorHash = "sha256-bGl8IZppwLDS6cRO4HmflwIOhH3rOhE/9slJATe+onI=";
+
+  src = fetchFromGitHub {
+    owner = "linkerd";
+    repo = "linkerd2";
+    rev = "stable-${version}";
+    sha256 = "135x5q0a8knckbjkag2xqcr76zy49i57zf2hlsa70iknynq33ys7";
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
+  passthru.updateScript = (./. + "/update-stable.sh");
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
diff --git a/pkgs/by-name/li/linkerd/update-stable.sh b/pkgs/by-name/li/linkerd/update-stable.sh
new file mode 100755
index 000000000000..8643262ec3ad
--- /dev/null
+++ b/pkgs/by-name/li/linkerd/update-stable.sh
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
+    jq 'map(.tag_name)' | grep -v -e '-rc' | grep stable | sed 's/["|,| ]//g' | sed 's/stable-//' | sort -V -r | head -n1)
+
+SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/stable-${VERSION}.tar.gz)
+
+setKV () {
+  sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
+}
+
+setKV version ${VERSION}
+setKV sha256 ${SHA256}
+setKV vendorHash "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=" # Necessary to force clean build.
+
+cd ../../../../../
+set +e
+VENDOR_HASH=$(nix-build --no-out-link -A linkerd 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
+set -e
+cd - > /dev/null
+
+if [ -n "${VENDOR_HASH:-}" ]; then
+  setKV vendorHash ${VENDOR_HASH}
+else
+  echo "Update failed. VENDOR_HASH is empty."
+  exit 1
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd2794918397..b8e47c23cbc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7966,7 +7966,6 @@ with pkgs;
 
   kubectl-convert = kubectl.convert;
 
-  linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_stable = linkerd;
 
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
