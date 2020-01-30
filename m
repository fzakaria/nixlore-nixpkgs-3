From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/azure: upload-image names the image better
Date: Thu, 30 Jan 2020 08:50:39 +0000
Message-ID: <78827.patch.83a04a12b1f8@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827/commits/83a04a12b1f8ff6c81133658e902ad94fd099e98
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/azure-new/upload-image.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/azure-new/upload-image.sh b/nixos/maintainers/scripts/azure-new/upload-image.sh
index 4f3da6778e89..4dd5cdfd019f 100755
--- a/nixos/maintainers/scripts/azure-new/upload-image.sh
+++ b/nixos/maintainers/scripts/azure-new/upload-image.sh
@@ -8,13 +8,16 @@ nix-build ./examples/basic/image.nix --out-link "azure"
 
 group="nixos-images"
 location="westus2"
-img_name="azure-image-todo-makethisbetter" # TODO: clean this up
-img_file="$(readlink -f ./azure/disk.vhd)" # TODO: this doesn't feel great either
+img_name="nixos-image"
+img_file="$(readlink -f ./azure/disk.vhd)"
 
 if ! az group show -n "${group}" &>/dev/null; then
   az group create --name "${group}" --location "${location}"
 fi
 
+# note: the disk access token song/dance is tedious
+# but allows us to upload direct to a disk image
+# thereby avoid storage accounts (and naming them) entirely!
 if ! az disk show -g "${group}" -n "${img_name}" &>/dev/null; then
   bytes="$(stat -c %s ${img_file})"
   size="30"
