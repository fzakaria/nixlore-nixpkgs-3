From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure revamp
Date: Mon, 03 Jun 2019 20:27:36 +0000
Message-ID: <62635.patch.d089806096c9@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635/commits/d089806096c9c25a214a6da98811f1e42513d01d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/azure/README.md     | 79 ++++++++++++++++
 nixos/maintainers/scripts/azure/az.sh         | 10 ++
 .../maintainers/scripts/azure/create-azure.sh |  8 --
 .../azure-config-user-custom.nix              | 14 +++
 .../azure/custom-image-example/default.nix    |  9 ++
 .../scripts/azure/images-ensure.sh            | 41 +++++++++
 nixos/maintainers/scripts/azure/mkimage.sh    | 91 +++++++++++++++++++
 nixos/maintainers/scripts/azure/mkvm.sh       | 36 ++++++++
 .../maintainers/scripts/azure/upload-azure.sh | 22 -----
 .../virtualisation/azure-bootstrap-blobs.nix  |  3 -
 nixos/modules/virtualisation/azure-common.nix | 12 ++-
 nixos/modules/virtualisation/azure-image.nix  | 14 ---
 nixos/modules/virtualisation/azure-images.nix | 20 +++-
 .../modules/virtualisation/azure-mkimage.nix  | 43 +++++++++
 14 files changed, 346 insertions(+), 56 deletions(-)
 create mode 100644 nixos/maintainers/scripts/azure/README.md
 create mode 100755 nixos/maintainers/scripts/azure/az.sh
 delete mode 100755 nixos/maintainers/scripts/azure/create-azure.sh
 create mode 100644 nixos/maintainers/scripts/azure/custom-image-example/azure-config-user-custom.nix
 create mode 100644 nixos/maintainers/scripts/azure/custom-image-example/default.nix
 create mode 100755 nixos/maintainers/scripts/azure/images-ensure.sh
 create mode 100755 nixos/maintainers/scripts/azure/mkimage.sh
 create mode 100755 nixos/maintainers/scripts/azure/mkvm.sh
 delete mode 100755 nixos/maintainers/scripts/azure/upload-azure.sh
 delete mode 100644 nixos/modules/virtualisation/azure-bootstrap-blobs.nix
 create mode 100644 nixos/modules/virtualisation/azure-mkimage.nix

diff --git a/nixos/maintainers/scripts/azure/README.md b/nixos/maintainers/scripts/azure/README.md
new file mode 100644
index 000000000000..d00ea5a236fb
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/README.md
@@ -0,0 +1,79 @@
+# nixos/azure
+
+#### Create & Upload "Official" Images
+
+1. Update `<nixpkgs>/nixos/modules/virtualisation/azure-images.nix`, as appropriate.
+2. From `<nixpkgs>/nixos/maintainers/scripts/azure`, run `./images-ensure.vhd`. This will ensure all images are built and re-upload them all.
+3. You should manually update `azure-images.nix` with the uploaded image URLs.
+
+```bash
+nvim ./../../../modules/virtualisation/azure-images.nix
+export AZURE_SUBSCRIPTION_ID="<production NixOS subscription ID>"
+export AZURE_RESOURCE_GROUP="NIXOS_PRODUCTION"
+export AZURE_STORAGE_ACCOUNT="nixosofficial"
+./az.sh login
+./images-ensure.vhd
+```
+
+
+#### Verifying Image
+
+```bash
+# ./az.sh wraps the Azure CLI using Docker (azure-cli isn't packaged for nixpkgs)
+./az.sh login
+
+# Choose URL from `azure-images.nix`.
+# Copy the VHD to your own subscription/location.
+$ ./mkimage.sh copy "https://nixos0westus2aff271ee.blob.core.windows.net/vhds/nixos-image-19.09.git.cmpkgs3-x86_64-linux.vhd"
+...
+/subscriptions/aff271ee-e9be-4441-b9bb-42f5af4cbaeb/resourceGroups/NIXOS_PRODUCTION/providers/Microsoft.Compute/images/nixos-image-19.09.git.cmpkgs3-x86_64-linux.vhd
+
+# Boot a VM from the image (template) you've created.
+$ ./mkvm.sh "/subscriptions/aff271ee-e9be-4441-b9bb-42f5af4cbaeb/resourceGroups/NIXOS_PRODUCTION/providers/Microsoft.Compute/images/nixos-image-19.09.git.cmpkgs3-x86_64-linux.vhd"
+...
+{
+  "fqdns": "vm-22389.westus2.cloudapp.azure.com",
+  "id": "/subscriptions/.../resourceGroups/rg/providers/Microsoft.Compute/virtualMachines/vm-22389",
+  "location": "westus2",
+  "macAddress": "00-0D-3A-F9-67-85",
+  "powerState": "VM running",
+  "privateIpAddress": "10.0.0.4",
+  "publicIpAddress": "52.250.109.186",
+  "resourceGroup": "rg",
+  "zones": ""
+} 
+```
+
+#### Custom Image
+
+You can chain these commands too, neat!
+
+```bash
+$ cd ./custom-image-example/
+
+$ out="$(nix-build custom-image-example/default.nix -A machine.config.system.build.azureImage --no-out-link)"
+$ imageid="$(./mkimage.sh upload "${out}")"
+$ ./mkvm.sh "${imageid}"
+...
+{
+  ...
+  "publicIpAddress": "52.250.109.186",
+}
+```
+
+### Background
+
+This functionality is somewhat non-trivial. It handles:
+1. creating *any and all* necessary missing resources
+2. replicating the specified VHD blob to your own storage account/location
+3. automatic unique naming per all of Azure's contraints: supports multi-region, multi-replica, multi-subscription magic, meaning it should "just work" out of the box, and the official account will be simply be official by naturing of living in the orificial NixOS storage account (identifiable by part of the storage account identifier which is present in the final VHD URI).)
+
+
+### NixOS Administrative Notes:
+
+We should:
+
+1. Make sure a few people have public-dir Azure accounts.
+2. Add them all to the RG that contains the SA, etc.
+3. Make sure at least two people remember that (1) they have access, (2) their microsoft account logins.
+
diff --git a/nixos/maintainers/scripts/azure/az.sh b/nixos/maintainers/scripts/azure/az.sh
new file mode 100755
index 000000000000..38dedad65dae
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/az.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env bash
+
+sudo docker run \
+  -it \
+  -v /nix:/nix \
+  -v /tmp/azure-cli:/tmp/azure-cli \
+  -e "AZURE_CONFIG_DIR=/tmp/azure-cli" \
+  -e "AZURE_STORAGE_CONNECTION_STRING=${AZURE_STORAGE_CONNECTION_STRING}" \
+  microsoft/azure-cli:latest az "${@}"
+
diff --git a/nixos/maintainers/scripts/azure/create-azure.sh b/nixos/maintainers/scripts/azure/create-azure.sh
deleted file mode 100755
index 2b22cb536619..000000000000
--- a/nixos/maintainers/scripts/azure/create-azure.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#! /bin/sh -e
-
-export NIX_PATH=nixpkgs=../../../..
-export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/azure-image.nix
-export TIMESTAMP=$(date +%Y%m%d%H%M)
-
-nix-build '<nixpkgs/nixos>' \
-   -A config.system.build.azureImage --argstr system x86_64-linux -o azure -j 10
diff --git a/nixos/maintainers/scripts/azure/custom-image-example/azure-config-user-custom.nix b/nixos/maintainers/scripts/azure/custom-image-example/azure-config-user-custom.nix
new file mode 100644
index 000000000000..47414a512ecf
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/custom-image-example/azure-config-user-custom.nix
@@ -0,0 +1,14 @@
+{ modulesPath, pkgs, ... }:
+
+{
+  imports = [
+    "${modulesPath}/virtualisation/azure-image.nix"
+  ];
+  config = {
+    environment.systemPackages = with pkgs; [
+      wget curl openssl tmux neovim
+    ];
+    services.openssh.permitRootLogin = "no";
+    security.sudo.wheelNeedsPassword = false;
+  };
+}
diff --git a/nixos/maintainers/scripts/azure/custom-image-example/default.nix b/nixos/maintainers/scripts/azure/custom-image-example/default.nix
new file mode 100644
index 000000000000..382e6afac554
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/custom-image-example/default.nix
@@ -0,0 +1,9 @@
+let
+  rev = "cmpkgs-latest";
+  nixpkgs = /root/code/nixpkgs;
+  mkAzureImage = (import "${nixpkgs}/nixos/modules/virtualisation/azure-mkimage.nix").mkAzureImage;
+in mkAzureImage {
+  inherit nixpkgs rev;
+  configFile = ./azure-config-user-custom.nix;
+  diskSize = 2048;
+}
diff --git a/nixos/maintainers/scripts/azure/images-ensure.sh b/nixos/maintainers/scripts/azure/images-ensure.sh
new file mode 100755
index 000000000000..a8e0b45315c4
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/images-ensure.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+# look ma, no NIX_PATH!
+unset NIXOS_CONFIG
+unset NIX_PATH
+
+OUTDIR="./result"
+images="../../../modules/virtualisation/azure-images.nix"
+
+function build() {
+  rev="${1}"
+  nix-build "${images}" -A "${rev}.machine.config.system.build.azureImage" --out-link "result/${rev}" |& tee "result/${rev}_buildlog";
+  
+  # note, this saves the nice label name separately (used for old images that
+  # just name their output disk "disk.vhd")
+  nix eval -f "${images}" "${rev}.name" --raw > "result/${rev}_name"
+}
+
+rm -rf "${OUTDIR}"
+mkdir -p "${OUTDIR}"
+
+# TODO: replace this with something that lists out the
+# images that don't have a URI yet
+declare -a builds=(
+  "nixos_19_03__606306e0eaacdaba1d3ada33485ae4cb413faeb5"
+)
+
+for brev in "${builds[@]}"; do
+  build "${brev}"
+done
+
+for brev in "${builds[@]}"; do
+  url="$(./mkimage.sh \
+    upload \
+    "result/${brev}/disk.vhd" \
+    "$(cat "result/${brev}_name")")"
+
+  echo "${brev}: ${url}"
+done
+
diff --git a/nixos/maintainers/scripts/azure/mkimage.sh b/nixos/maintainers/scripts/azure/mkimage.sh
new file mode 100755
index 000000000000..28457244022b
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/mkimage.sh
@@ -0,0 +1,91 @@
+#!/usr/bin/env bash
+
+# usage(s):
+#  export AZURE_SUBSCRIPTION_ID="aff271ee-e9be-4441-b9bb-42f5af4cbaeb"
+#  copy "https://nixos.net/nixos.vhd"
+#  ./mkimage.sh upload "result/nixos.19.03-git-abcdef.vhd"
+#  ./mkimage.sh upload "result/disk.vhd" "nixos.19.03-git-abcdef.vhd"
+
+set -euo pipefail
+
+function az() { ./az.sh "${@}" --subscription "${AZURE_SUBSCRIPTION_ID}"; }
+export AZURE_SUBSCRIPTION_ID="${AZURE_SUBSCRIPTION_ID:-"aff271ee-e9be-4441-b9bb-42f5af4cbaeb"}" 
+export AZURE_LOCATION="${AZURE_LOCATION:-"westus2"}"
+
+export AZURE_RESOURCE_GROUP="NIXOS_TESTING"
+export AZURE_STORAGE_CONTAINER="vhds"
+export AZURE_STORAGE_TYPE="Premium_LRS"
+export AZURE_REPLICA=0
+export AZURE_STORAGE_ACCOUNT_DEF="nixos${AZURE_REPLICA}${AZURE_LOCATION}$(echo "${AZURE_SUBSCRIPTION_ID}" | cut -d- -f1)" # note: expert: stg acct uniqueness is hard
+export AZURE_STORAGE_ACCOUNT="${AZURE_STORAGE_ACCOUNT:-"${AZURE_STORAGE_ACCOUNT_DEF}"}"
+
+if [[ "${1:-}" == "copy" ]]; then
+  mode="copy"
+  target="${2}"
+  imgname="$(basename "${target}")"
+
+elif [[ "${1:-}" == "upload" ]]; then
+  mode="upload"
+  target="$(readlink -f "${2}")"
+  imgname="$(basename "${target}")"
+  # if another arg is passed, use it to override the target blob/img name
+  if [[ "${3:-}" != "" ]]; then
+    imgname="${3}"
+  fi
+else
+  printf "must specify 'copy <uri>', or 'upload <file>'" >/dev/stderr
+  exit -1
+fi
+
+az group create -l "${AZURE_LOCATION}" -n "${AZURE_RESOURCE_GROUP}" >/dev/null
+
+if az image show -n "$imgname" -g "${AZURE_RESOURCE_GROUP}" &>/dev/null; then
+  imgid="$(az image show -g "${AZURE_RESOURCE_GROUP}" -n "$imgname" -o tsv --query 'id' | tr -d '\r')"
+  echo -n "${imgid}"
+  exit 0
+fi
+
+az storage account show -n "$AZURE_STORAGE_ACCOUNT" -g "${AZURE_RESOURCE_GROUP}" >/dev/null || \
+  az storage account create -n "$AZURE_STORAGE_ACCOUNT" -g "${AZURE_RESOURCE_GROUP}" --sku "$AZURE_STORAGE_TYPE" --kind "StorageV2" >/dev/null
+export AZURE_STORAGE_CONNECTION_STRING="$(az storage account show-connection-string \
+  -n "$AZURE_STORAGE_ACCOUNT" -g "${AZURE_RESOURCE_GROUP}" --query connectionString --output tsv | tr -d '\r')"
+az storage container show -n "$AZURE_STORAGE_CONTAINER" >/dev/null || \
+  az storage container create \
+  --name "$AZURE_STORAGE_CONTAINER" \
+   >/dev/null
+  #--public-access "container" \
+
+az storage blob show --container "$AZURE_STORAGE_CONTAINER" --name "$imgname" >/dev/null || \
+  (
+    if [[ "${mode}" == "upload" ]]; then
+      az storage blob upload \
+        --file "${target}" \
+        --container-name "$AZURE_STORAGE_CONTAINER" \
+        --name "$imgname" >/dev/null
+    elif [[ "${mode}" == "copy" ]]; then
+      az storage blob copy start \
+        --source-uri "${target}" \
+        --destination-container "$AZURE_STORAGE_CONTAINER" \
+        --destination-blob "$imgname" >/dev/null
+    fi
+  )
+while true; do
+  status="$(az storage blob show --container "$AZURE_STORAGE_CONTAINER" --name "$imgname")"
+  status="$(echo "${status}" | jq -r '.properties.copy.status')"
+  [[ "${status}" == "success" || "${status}" == "null" ]] && break
+  sleep 5
+done;
+
+az image show -g "${AZURE_RESOURCE_GROUP}" -n "$imgname" >/dev/null || \
+  az image create \
+    --name "$imgname" \
+    --source "$(az storage blob url -c "$AZURE_STORAGE_CONTAINER" -n "$imgname" -o tsv | tr -d '\r')" \
+    --resource-group "${AZURE_RESOURCE_GROUP}" \
+    --location "${AZURE_LOCATION}" \
+    --storage-sku "Premium_LRS" \
+    --os-disk-caching ReadWrite \
+    --os-type "Linux" >/dev/null
+
+imgid="$(az image show -g "${AZURE_RESOURCE_GROUP}" -n "$imgname" -o tsv --query 'id' | tr -d '\r')"
+echo -n "${imgid}"
+exit 0
diff --git a/nixos/maintainers/scripts/azure/mkvm.sh b/nixos/maintainers/scripts/azure/mkvm.sh
new file mode 100755
index 000000000000..e1915c506a1b
--- /dev/null
+++ b/nixos/maintainers/scripts/azure/mkvm.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+function az() { ./az.sh "${@}" --subscription "${AZURE_SUBSCRIPTION_ID}"; }
+
+export AZURE_HOSTNAME="xx${AZURE_HOSTNAME:-"nixos-${RANDOM}"}"
+export AZURE_LOCATION="${AZURE_LOCATION:="westus2"}"
+export AZURE_SIZE="${AZURE_SIZE:-"Standard_D4s_v3"}"
+export AZURE_RESOURCE_GROUP="${AZURE_HOSTNAME}-${AZURE_LOCATION}"
+export AZURE_SUBSCRIPTION_ID="${AZURE_SUBSCRIPTION_ID:-"aff271ee-e9be-4441-b9bb-42f5af4cbaeb"}" 
+
+sshpubkey="$(ssh-add -L)"
+imgid="${1}"
+
+az group create \
+  --location "${AZURE_LOCATION}" \
+  --name "${AZURE_RESOURCE_GROUP}"
+
+export AZURE_USER="${USER}"
+[[ "${AZURE_USER}" == "root" ]] && export AZURE_USER="azureuser"
+export AZURE_PASSWORD="${AZURE_PASSWORD:-"TheN!x0sL0r!s"}"
+
+az vm create \
+  --resource-group "${AZURE_RESOURCE_GROUP}" \
+  --location "${AZURE_LOCATION}" \
+  --name "${AZURE_HOSTNAME}" \
+  --image "${imgid}" \
+  --size "${AZURE_SIZE}" \
+  --os-disk-size-gb "50" \
+  --storage-sku "Premium_LRS" \
+  --os-disk-caching "ReadWrite" \
+  --admin-username "${AZURE_USER}" \
+  --admin-password "${AZURE_PASSWORD}" \
+  --ssh-key-value "${sshpubkey}" \
+  --public-ip-address-allocation "static" \
+  --public-ip-address-dns-name "${AZURE_HOSTNAME}"
diff --git a/nixos/maintainers/scripts/azure/upload-azure.sh b/nixos/maintainers/scripts/azure/upload-azure.sh
deleted file mode 100755
index 2ea35d1d4c33..000000000000
--- a/nixos/maintainers/scripts/azure/upload-azure.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#! /bin/sh -e
-
-export STORAGE=${STORAGE:-nixos}
-export THREADS=${THREADS:-8}
-
-azure-vhd-utils-for-go  upload --localvhdpath azure/disk.vhd  --stgaccountname "$STORAGE"  --stgaccountkey "$KEY" \
-   --containername images --blobname nixos-unstable-nixops-updated.vhd --parallelism "$THREADS" --overwrite
-
-
-
-
-
-
-
-
-
-
-
-
-
-
-
diff --git a/nixos/modules/virtualisation/azure-bootstrap-blobs.nix b/nixos/modules/virtualisation/azure-bootstrap-blobs.nix
deleted file mode 100644
index 281be9a12318..000000000000
--- a/nixos/modules/virtualisation/azure-bootstrap-blobs.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-    "16.03" = "https://nixos.blob.core.windows.net/images/nixos-image-16.03.847.8688c17-x86_64-linux.vhd";
-}
diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index 03239991b95a..55f31dff01c0 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -19,12 +19,18 @@ with lib;
   # way to select them anyway.
   boot.loader.grub.configurationLimit = 0;
 
-  fileSystems."/".device = "/dev/disk/by-label/nixos";
+  fileSystems."/" = {
+    device = "/dev/disk/by-label/nixos";
+    autoResize = true;
+    fsType = "ext4";
+  };
+  boot.growPartition = true;
+  services.udisks2.enable = false;
 
   # Allow root logins only using the SSH key that the user specified
   # at instance creation time, ping client connections to avoid timeouts
   services.openssh.enable = true;
-  services.openssh.permitRootLogin = "prohibit-password";
+  services.openssh.permitRootLogin = lib.mkDefault "prohibit-password";
   services.openssh.extraConfig = ''
     ClientAliveInterval 180
   '';
@@ -58,7 +64,5 @@ with lib;
     ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:13", ATTR{removable}=="0", SYMLINK+="disk/by-lun/13"
     ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:14", ATTR{removable}=="0", SYMLINK+="disk/by-lun/14"
     ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:15", ATTR{removable}=="0", SYMLINK+="disk/by-lun/15"
-
   '';
-
 }
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index dd2108ccc379..109edf37fa6f 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -1,21 +1,7 @@
 { config, lib, pkgs, ... }:
 
 with lib;
-let
-  diskSize = 2048;
-in
 {
-  system.build.azureImage = import ../../lib/make-disk-image.nix {
-    name = "azure-image";
-    postVM = ''
-      ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd
-    '';
-    configFile = ./azure-config-user.nix;
-    format = "raw";
-    inherit diskSize;
-    inherit config lib pkgs;
-  };
-
   imports = [ ./azure-common.nix ];
 
   # Azure metadata is available as a CD-ROM drive.
diff --git a/nixos/modules/virtualisation/azure-images.nix b/nixos/modules/virtualisation/azure-images.nix
index 22c82fc14f65..df52d4e12854 100644
--- a/nixos/modules/virtualisation/azure-images.nix
+++ b/nixos/modules/virtualisation/azure-images.nix
@@ -1,5 +1,15 @@
-let self = {
-  "16.09" = "https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd";
-
-  latest = self."16.09";
-}; in self
+let
+  mkAzureImage = (import ./azure-mkimage.nix).mkAzureImage;
+in rec {
+  # export the function so others can use it:
+  inherit mkAzureImage;
+  
+  nixos_19_03__606306e0eaacdaba1d3ada33485ae4cb413faeb5 = mkAzureImage rec {
+    rev = "606306e0eaacdaba1d3ada33485ae4cb413faeb5";
+    url = "";
+    nixpkgs = builtins.fetchTarball {
+      url = "https://github.com/nixos/nixpkgs/archive/${rev}.tar.gz";
+      sha256 = "06c10c5ayxjhim4c5a3xf3f71g3alklf7wh8lnp1vr5qr6kw4ci7";
+    };
+  };
+}
diff --git a/nixos/modules/virtualisation/azure-mkimage.nix b/nixos/modules/virtualisation/azure-mkimage.nix
new file mode 100644
index 000000000000..eb0d578c77ae
--- /dev/null
+++ b/nixos/modules/virtualisation/azure-mkimage.nix
@@ -0,0 +1,43 @@
+let
+  mkAzureImage = {
+    nixpkgs,
+    rev,
+    configFile ? ["${nixpkgs}/nixos/modules/virtualisation/azure-config-user.nix"],
+    extraModules ? [],
+    diskSize?1536,
+    ... 
+  }:
+  let
+    pkgs = import (nixpkgs) {
+      inherit (machine.config.nixpkgs) config overlays;
+    };
+    machine = import "${nixpkgs}/nixos/lib/eval-config.nix" {
+      modules = [
+        configFile
+        ({config, ...}: {
+          system.nixos.revision = rev;
+          system.nixos.versionSuffix = ".git.${rev}";
+          system.build.azureImage = import ../../lib/make-disk-image.nix {
+            name = "azure-image";
+            postVM = ''
+              export disk="$out/nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.vhd"
+              ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $disk
+              rm -f $diskImage
+              ln -s $disk $out/disk.vhd
+            '';
+            configFile = configFile;
+            format = "raw";
+            inherit diskSize;
+            inherit config pkgs; inherit (pkgs) lib;
+          };
+        })
+      ] ++ extraModules;
+    };
+  in {
+    name = "nixos-image-${machine.config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.vhd";
+    machine = machine;
+  };
+in
+{
+  mkAzureImage = mkAzureImage;
+}
