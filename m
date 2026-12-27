From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3s_1_35: 1.35.11+k3s1 -> 1.35.12+k3s1
Date: Sun, 27 Dec 2026 16:21:57 +0000
Message-ID: <608122.patch.e55e677271b9@nixpkgs.nixlore.dev>
In-Reply-To: <608122@nixpkgs.nixlore.dev>
References: <608122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608122/commits/e55e677271b9cfddafb4ff3e5d3ea1d0d27c7d3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.35.12%2Bk3s1

Warning:

This release upgrades Traefik chart to v40.x which includes
a breaking change for the ingress-nginx migration: the
provider name changes from kubernetesIngressNginx to
kubernetesIngressNGINX. Check
https://github.com/traefik/traefik-helm-chart/releases/tag/v40.0.0
for more details

(cherry picked from commit 45ddcb6623137115328aa91135cb6d9a9d772291)
---
 .../cluster/k3s/1_35/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_35/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_35/versions.nix  | 16 ++++++-------
 3 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
index 361476f85271..08c036f0f708 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.8+up40.1.0.tgz";
-    sha256 = "0ncs2fa9anmavfazx884d0ah5rgwh9050vapy1zqxdgxm9jnz6i9";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.10+up40.1.0.tgz";
+    sha256 = "0lqlwy50ai2g40nqd0ixbdalbncj66liaf5xj55dsg5834qk4nz0";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.8+up40.1.0.tgz";
-    sha256 = "03265ls1h6xfbl6arw2ly12300rmimjxf01xka785ic0ia9kx271";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.10+up40.1.0.tgz";
+    sha256 = "0gmlg244v734raj7hbl702axa640y52fxgccksbprxkqf5hf41bm";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
index 7546eb1ac601..b790ae1f0e4d 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "edaeb94785dfa88a6acf9dc844e57dea8b32ed2c0cda9348f39f4007b43f3312"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "afc6ed19af678d3f1a35f73684aa41daf15ec6961a066b310288ddc0a17d6021"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "a6b64d13f6fefd1d8580bf8e287771d46c96136031190982d13ba44aada0634d"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "f4d8b877350eac327e5851826317efc9e884339d558bc842d28a112f4230b3e6"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "b965341d0f7e2756049ce7d21d7f79fb41507514dd10995cee3bdd5757182592"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "cbce08624006b339ebd19ee5cc49257bd7443b3a2ceb5846c43ccd99fba64dbc"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "11eb1c8169089ca9a15a7f2eca5a94a5d465e1b34807eb7bd8512d0b5cfe53c3"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "e823d2f1947c1c62c3e48e6d27db7f1ac08939f49ff4451694bc83962537ccf6"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "fc582a51b9bf27c425d9d9f619b2782369ddefb7cc668812d5ffe826280c6bbb"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "0ef5555277fcbc99d72036b257e7dd663ae3d0e57a5dd795a89449ec753bdc19"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "c0ddd11f4fca0dfa9962597f5501abb6569c1ebb4bc779fb8abf3e109b4e4dac"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.12%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "8b331d24f6e62c1fb3f749c76b7d209f5e32632f2f0c0faf018cba6609aa3ad7"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
index 3d1e56b751a6..faaf94c6006a 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
@@ -1,12 +1,12 @@
 {
-  k3sVersion = "1.35.11+k3s1";
-  k3sCommit = "131e6d9a0cfebfa9824f44878737e02890b9f5de";
-  k3sRepoSha256 = "0m837l4px6bvw6i0h82bza7dywhkxb57vfwm4gacm6dm6qwq6vm9";
-  k3sVendorHash = "sha256-S43FYcy5Oy1BjmJdxYqVoXgdxi9sw1y5db5WnHnMAo4=";
+  k3sVersion = "1.35.12+k3s1";
+  k3sCommit = "45ade48cec60cae78c6a8c52670e0ca987e0afa5";
+  k3sRepoSha256 = "1yb1nljc2hpg4vxb60zjjm15ypnh4vl5fq26gi8j9z6y4lbigm7q";
+  k3sVendorHash = "sha256-B0LVVugXXs3TDQiBbCbe2Vuvnw36Xwse6d1yesck248=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.4";
-  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
+  k3sRootVersion = "0.15.5";
+  k3sRootSha256 = "19l3w08ri2mzpv745pmg5blgry52g9gx5qa48mhm03v2al3w9cfk";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
   containerdVersion = "2.2.10-k3s1";
@@ -15,7 +15,7 @@
   criCtlVersion = "1.35.0-k3s2";
   flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.11.1-k3s2";
+  kubeRouterVersion = "v2.12.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s3";
-  helmJobVersion = "v0.14.0-build20261106";
+  helmJobVersion = "v0.14.2-build20261207";
 }
