From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] xen_4_8-{light,slim}: fix build
Date: Wed, 05 Feb 2020 21:11:47 +0000
Message-ID: <79293.patch.91b7e73bbcb6@nixpkgs.nixlore.dev>
In-Reply-To: <79293@nixpkgs.nixlore.dev>
References: <79293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79293/commits/91b7e73bbcb688e4b7de44752ebaee892d6fa31b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/4.8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/xen/4.8.nix b/pkgs/applications/virtualization/xen/4.8.nix
index a8d107698248..8cc9c23d2bfd 100644
--- a/pkgs/applications/virtualization/xen/4.8.nix
+++ b/pkgs/applications/virtualization/xen/4.8.nix
@@ -186,7 +186,7 @@ callPackage (import ./generic.nix (rec {
     sed 1i'#include <sys/sysmacros.h>' \
       -i tools/blktap2/control/tap-ctl-allocate.c \
       -i tools/libxl/libxl_device.c \
-      -i tools/qemu-xen/hw/9pfs/9p.c
+      ${optionalString withInternalQemu "-i tools/qemu-xen/hw/9pfs/9p.c"}
 
     sed -i -e '/sys\/sysctl\.h/d' tools/blktap2/drivers/block-remus.c
   '';
