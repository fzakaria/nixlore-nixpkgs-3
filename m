From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gce/create-gce.sh: do not clobber NIX_PATH
Date: Thu, 13 Apr 2017 07:15:44 +0000
Message-ID: <24869.patch.7abe91613f5b@nixpkgs.nixlore.dev>
In-Reply-To: <24869@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869/commits/7abe91613f5b01da553e613852956abeb129ff78
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows NIX_PATH to be overwritten to build a different release
---
 nixos/maintainers/scripts/gce/create-gce.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
index bf80b2f76d03..09c8eaf13beb 100755
--- a/nixos/maintainers/scripts/gce/create-gce.sh
+++ b/nixos/maintainers/scripts/gce/create-gce.sh
@@ -3,16 +3,13 @@
 
 set -euo pipefail
 
-DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
-NIXPKGS_ROOT="$DIR/../../../../"
 BUCKET_NAME="${BUCKET_NAME:-nixos-images}"
-export NIX_PATH=nixpkgs="$NIXPKGS_ROOT"
-export NIXOS_CONFIG="$NIXPKGS_ROOT/nixos/modules/virtualisation/google-compute-image.nix"
 TIMESTAMP="$(date +%Y%m%d%H%M)"
 export TIMESTAMP
 
 nix-build '<nixpkgs/nixos>' \
    -A config.system.build.googleComputeImage \
+   --arg configuration "{ imports = [ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]; }" \
    --argstr system x86_64-linux \
    -o gce \
    --option extra-binary-caches https://hydra.nixos.org \
