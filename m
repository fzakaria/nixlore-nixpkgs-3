From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/azure: upload-image.sh cleanup $1 handling
Date: Thu, 30 Jan 2020 08:50:40 +0000
Message-ID: <78827.patch.8c1d507a14b9@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827/commits/8c1d507a14b90e35cff6704abf130db912dc3f2c
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/azure-new/upload-image.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/azure-new/upload-image.sh b/nixos/maintainers/scripts/azure-new/upload-image.sh
index 4dd5cdfd019f..1466dcd1f0a2 100755
--- a/nixos/maintainers/scripts/azure-new/upload-image.sh
+++ b/nixos/maintainers/scripts/azure-new/upload-image.sh
@@ -2,9 +2,9 @@
 set -euo pipefail
 set -x
 
-attr="${1:-"azbasic"}"
+image_nix="${1:-"./examples/basic/image.nix"}"
 
-nix-build ./examples/basic/image.nix --out-link "azure"
+nix-build "${image_nix}" --out-link "azure"
 
 group="nixos-images"
 location="westus2"
