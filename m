From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkerd: 2.14.9 -> 2.20
Date: Mon, 21 Dec 2026 15:07:28 +0000
Message-ID: <605576.patch.7d38f150e79b@nixpkgs.nixlore.dev>
In-Reply-To: <605576@nixpkgs.nixlore.dev>
References: <605576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605576/commits/7d38f150e79bf372586bd66f2d2b38ca61cff7bb
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/linkerd/2026-12-15.log
Changelog: https://linkerd.io/releases/
Diff: https://github.com/linkerd/linkerd2/compare/stable-2.14.9...version-2.20

Assisted-by: Crush (gemini-4-neon)
---
 pkgs/applications/networking/cluster/linkerd/default.nix  | 6 +++---
 pkgs/applications/networking/cluster/linkerd/generic.nix  | 4 ++--
 .../networking/cluster/linkerd/update-stable.sh           | 8 ++++----
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index 0a80fd2bac2d..8d53c578443c 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -2,7 +2,7 @@
 
 (callPackage ./generic.nix { }) {
   channel = "stable";
-  version = "2.14.9";
-  sha256 = "135x5q0a8knckbjkag2xqcr76zy49i57zf2hlsa70iknynq33ys7";
-  vendorHash = "sha256-bGl8IZppwLDS6cRO4HmflwIOhH3rOhE/9slJATe+onI=";
+  version = "2.20";
+  sha256 = "0mz24d3bhc3li9qwxh0zx00c1vqr0bdd879fhn67ddfzmf09gkws";
+  vendorHash = "sha256-wTllIS5V88+oc88hykSY2t2/MLrwtN9lDtrQxPT3e8E=";
 }
diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
index 7df69dabc1e2..a892b87e2681 100644
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ b/pkgs/applications/networking/cluster/linkerd/generic.nix
@@ -20,13 +20,13 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "linkerd";
     repo = "linkerd2";
-    rev = "${channel}-${version}";
+    rev = if channel == "edge" then "edge-${version}" else "version-${version}";
     inherit sha256;
   };
 
   subPackages = [ "cli" ];
 
-  preBuild = ''
+  preBuild = lib.optionalString (channel == "edge") ''
     env GOFLAGS="" go generate ./pkg/charts/static
     env GOFLAGS="" go generate ./jaeger/static
     env GOFLAGS="" go generate ./multicluster/static
diff --git a/pkgs/applications/networking/cluster/linkerd/update-stable.sh b/pkgs/applications/networking/cluster/linkerd/update-stable.sh
index 8643262ec3ad..eaa40406943d 100755
--- a/pkgs/applications/networking/cluster/linkerd/update-stable.sh
+++ b/pkgs/applications/networking/cluster/linkerd/update-stable.sh
@@ -5,11 +5,11 @@ set -x -eu -o pipefail
 
 cd $(dirname "$0")
 
-VERSION=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
-    --silent https://api.github.com/repos/linkerd/linkerd2/releases | \
-    jq 'map(.tag_name)' | grep -v -e '-rc' | grep stable | sed 's/["|,| ]//g' | sed 's/stable-//' | sort -V -r | head -n1)
+VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    --silent https://api.github.com/repos/linkerd/linkerd2/git/matching-refs/tags/version- | \
+    jq -r '.[].ref | sub("^refs/tags/version-"; "")' | grep -v -e '-rc' | sort -V -r | head -n1)
 
-SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/stable-${VERSION}.tar.gz)
+SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linkerd/linkerd2/archive/refs/tags/version-${VERSION}.tar.gz)
 
 setKV () {
   sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
