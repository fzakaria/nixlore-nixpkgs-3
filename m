From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rke2_1_34: drop
Date: Sun, 13 Dec 2026 16:25:53 +0000
Message-ID: <601916.patch.e7c54cc9757e@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916/commits/e7c54cc9757e8f8c9de39dd3bc4aa31e6fb86192
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL: https://kubernetes.io/releases/1.34/
---
 .../cluster/rke2/1_34/images-versions.json    | 138 ------------------
 .../networking/cluster/rke2/1_34/versions.nix |  13 --
 .../networking/cluster/rke2/default.nix       |   2 -
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 1 insertion(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
 delete mode 100644 pkgs/applications/networking/cluster/rke2/1_34/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
deleted file mode 100644
index 1b7c924a4fbf..000000000000
--- a/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "a4ea64d17371171d8fa0357b235ca475269b81c00b268d83ef514d0e277ae5c4"
-  },
-  "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "f6bf5bc3cc3e3f339f30144fc777ae9941161ef466db2b18aae37946022e71e3"
-  },
-  "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "a9ccb0de2bd35b3b7516f0c9c1e71fa14e814fa51e8c1e2bd0394d190cac2894"
-  },
-  "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "281855e063a16b0c49c231519bb4a39c2ae0bd2b78a192e25d76a753d6dc7378"
-  },
-  "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "e1b5b82a3f69c22d98c86a84a4aff74150eb821f5094af49351f77341236cca3"
-  },
-  "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
-  },
-  "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "56a9d5581783a552475b40736a376e6bdbbbe5c92e0831c06b16efa26bb73253"
-  },
-  "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "47874793503c69566c1bc5029014aec986fc10f15a5d56c39f08eca625382f20"
-  },
-  "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "ad9e126afc4ea1a70a0067487fadd0e2773a46f00a1fce69f035369265be0fb4"
-  },
-  "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "c861ffbeb26bff711385925ca683068e99d30868d4caedfdd40fd32d0f661c23"
-  },
-  "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "25b5af5b7a5b027b18ba3045eeb529cc73089f102546a90e84c5d7c817b676b9"
-  },
-  "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "f7865dfadbb7627d08cf503fd617db92d87e431cbebb77a47fcff526da180827"
-  },
-  "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "dcc06a166c5d198fdc26ff97dcd13b0912d4e7e1c096653c9381a5da0104d7c7"
-  },
-  "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "dc6aa466cc9976b0643541f5f5e2ca27aa9e2426d8b19822b34a8709ffdeb973"
-  },
-  "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "0c089f67d47b7b9172362970d5fe1e1c186200b63e6d67eb77eec153e89c940d"
-  },
-  "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "e6092628e7f7a3ef8e24169f0fadc57d67665406ed1f707f1e9b8f9914ec9361"
-  },
-  "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "d2068576c1ea7a417a37ed95197312460687a71e221998f35c47ae0916d0418c"
-  },
-  "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
-  },
-  "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "622a1e28901cef95718863eb497c437ce1b77d83b94b2e73c4e6592eccae7dd9"
-  },
-  "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
-  },
-  "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "bae4b38c12c41968c678f711e0c83d6c258eff1f51cc9ee67a39842aeb24e0e1"
-  },
-  "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "bbc832972e546957577d704fdd02e65fa99ea37eec7821380868066b4c82cee3"
-  },
-  "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "50ecfe8b121fd9d6797ab8190b15aef95294a9112ad272f7664a714330c6c274"
-  },
-  "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "51c9b9477baca3ca0f620f1c2a7e866aa592152ec84718bfd4b71e7ca224b266"
-  },
-  "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "769a0e53cd14764bf1432a83abf28d3635a80ec3b0b0262be9800187d82bde79"
-  },
-  "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "7ac040e8ad02dbd031b788dcb1e8a06d81f2ef8a7997887c08cbf5197f5ca86c"
-  },
-  "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "898875e3f58ddb2de29be1aada3d3938b11e6e26974ff02fb9acb253cf578d79"
-  },
-  "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "27b787006bf9e2c6c4eac877eea3b66ce10aad91202e118ca9c1f78442823fd4"
-  },
-  "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "1fd5a10dd23fcf302692039f3adcc1aef6c5c56be3c4b62c2a85805a8fbc2861"
-  },
-  "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "b0f3ecd052cc37a52bcd87ba22cd5bc3da3c1328800b3171d1f656c1b8da260e"
-  },
-  "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "f76ef9b12f506d69d26a62527a66fbab88e85f758292ff40cda3ae91d7a5517c"
-  },
-  "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "159504ec178c580959e7e3bb4035c7cc6095a6d40da73f9d2ab9b59be54b74e3"
-  },
-  "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "ecc5b4b16d75c2f2c15b66ce4991e3625da8ca43a529f45a83c48f9f55ff36ee"
-  },
-  "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "e51a16457c824e737ee2bb2cefe6699a70645679c69154312c38de7407513637"
-  }
-}
diff --git a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
deleted file mode 100644
index 9aaf4feb6779..000000000000
--- a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  rke2Version = "1.34.13+rke2r1";
-  rke2Commit = "5f4b3c5ba1c67b5aee95dbf055faecdb261872fb";
-  rke2TarballHash = "sha256-tFh5lewXdc0XJuO0AwCVjYO8hqO1kgFNby3TGfOeXl8=";
-  rke2VendorHash = "sha256-XYvWGbAsZhu6UVWtdzmT/Cvy1Jr2N1dUYVQz8BpbDKs=";
-  k8sImageTag = "v1.34.13-rke2r1-build20261029";
-  etcdVersion = "v3.6.14-k3s3-build20261020";
-  pauseVersion = "3.10.2";
-  ccmVersion = "v1.34.13-0.20261016153036-a722e6511b81-build20261021";
-  dockerizedVersion = "v1.34.13-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
-  imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
-}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index b6a2ade730d9..f3cd108e6da5 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,8 +5,6 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 rec {
-  rke2_1_34 = common (import ./1_34/versions.nix) extraArgs;
-
   rke2_1_35 = common (import ./1_35/versions.nix) extraArgs;
 
   rke2_1_36 = common (import ./1_36/versions.nix) extraArgs;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e0ae5788ceb..ddea923866d3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2513,6 +2513,7 @@ mapAliases {
   rke2_1_31 = throw "'rke2_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   rke2_1_32 = throw "'rke2_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-04-04
   rke2_1_33 = throw "'rke2_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-09-02
+  rke2_1_34 = throw "'rke2_1_34' has been removed from nixpkgs as it has reached end of life"; # Added 2026-12-13
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
   rmfuse = throw "'rmfuse' has been removed from nixpkgs because it's not working with the upstream service anymore"; # Added 2026-11-08
   rnsapi = throw "'rnsapi' has been removed as it is unmaintained upstream."; # Added 2026-11-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4b7313dd98..71f3b9339ca1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8280,7 +8280,6 @@ with pkgs;
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
   inherit (callPackage ../applications/networking/cluster/rke2 { })
-    rke2_1_34
     rke2_1_35
     rke2_1_36
     rke2_1_37
