From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] make GCE image overridable
Date: Wed, 07 Nov 2018 04:58:51 +0000
Message-ID: <49854.patch.393afc6b4f82@nixpkgs.nixlore.dev>
In-Reply-To: <49854@nixpkgs.nixlore.dev>
References: <49854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49854/commits/393afc6b4f821447aae37fe06989cdf395d2f411
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/google-compute-image.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 795858e5eae2..4840f5d811c1 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -8,17 +8,17 @@ in
 {
   imports = [ ../profiles/headless.nix ../profiles/qemu-guest.nix ];
 
-  system.build.googleComputeImage = import ../../lib/make-disk-image.nix {
+  system.build.googleComputeImage = lib.customisation.makeOverridable (import ../../lib/make-disk-image.nix) {
     name = "google-compute-image";
     postVM = ''
-      PATH=$PATH:${pkgs.stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
+      PATH=$PATH:${with pkgs; stdenv.lib.makeBinPath [ gnutar gzip ]}
       pushd $out
       mv $diskImage disk.raw
       tar -Szcf nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.raw.tar.gz disk.raw
       rm $out/disk.raw
       popd
     '';
-    configFile = <nixpkgs/nixos/modules/virtualisation/google-compute-config.nix>;
+    configFile = ./google-compute-config.nix;
     format = "raw";
     inherit diskSize;
     inherit config lib pkgs;
