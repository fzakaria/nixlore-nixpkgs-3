From: =?utf-8?q?Micha=C3=ABl_Faille?= <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubernetes : As Kubernetes 1.3 DNS is a built-in service
Date: Fri, 16 Sep 2016 19:30:38 +0000
Message-ID: <18673.patch.2f87afb9e45a@nixpkgs.nixlore.dev>
In-Reply-To: <18673@nixpkgs.nixlore.dev>
References: <18673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18673/commits/2f87afb9e45ac1e03f7fdc81e8f34dab93b2063f
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 75083409ba7b..3a63ce7d21f9 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -20,15 +20,13 @@ stdenv.mkDerivation rec {
 
     substituteInPlace "hack/lib/golang.sh" --replace "_cgo" ""
     patchShebangs ./hack
-    hack/build-go.sh --use_go_build
 
-    (cd cluster/addons/dns/kube2sky && go build ./kube2sky.go)
+    hack/build-go.sh --use_go_build
   '';
 
   installPhase = ''
     mkdir -p "$out/bin" "$out"/libexec/kubernetes/cluster
     cp _output/local/go/bin/{kube*,hyperkube} "$out/bin/"
-    cp cluster/addons/dns/kube2sky/kube2sky "$out/bin/"
     cp cluster/saltbase/salt/helpers/safe_format_and_mount "$out/libexec/kubernetes"
     cp -R hack "$out/libexec/kubernetes"
     cp cluster/update-storage-objects.sh "$out/libexec/kubernetes/cluster"
