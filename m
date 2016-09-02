From: "Paul Thornthwaite" <tokengeek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brightbox-image: fix eval of build Brightbox image
Date: Fri, 02 Sep 2016 10:07:47 +0000
Message-ID: <18210.patch.e718a52f7839@nixpkgs.nixlore.dev>
In-Reply-To: <18210@nixpkgs.nixlore.dev>
References: <18210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18210/commits/e718a52f7839beafbc4432d6fc723b792d66d08f
X-GitHub-Login: tokengeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to use `makeBinPath` used `stdenv` which is undefined when
evaluating.

`lib` is already an input and can be used directly.
---
 nixos/modules/virtualisation/brightbox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/brightbox-image.nix b/nixos/modules/virtualisation/brightbox-image.nix
index 760a7100c6e0..ab49d8871f85 100644
--- a/nixos/modules/virtualisation/brightbox-image.nix
+++ b/nixos/modules/virtualisation/brightbox-image.nix
@@ -20,7 +20,7 @@ in
 
           postVM =
             ''
-              PATH=$PATH:${stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
+              PATH=$PATH:${lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
               pushd $out
               ${pkgs.qemu_kvm}/bin/qemu-img convert -c -O qcow2 $diskImageBase nixos.qcow2
               rm $diskImageBase
