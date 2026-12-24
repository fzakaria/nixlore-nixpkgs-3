From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc-overlay: remove obsolete comment
Date: Thu, 24 Dec 2026 18:13:54 +0000
Message-ID: <606987.patch.69297759f965@nixpkgs.nixlore.dev>
In-Reply-To: <606987@nixpkgs.nixlore.dev>
References: <606987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606987/commits/69297759f965417d761216208730418054650736
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd allows symlinks since commit aa776aefba ("machine-id-setup:
follow symlink target on --commit").
---
 nixos/modules/system/etc/etc-activation.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 0674cb2e9c0c..0f43a05c4e56 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -182,10 +182,7 @@
       # on top, and ConditionFirstBoot will be false (the file will never
       # change, so this makes sense). See machine-id(5) "First Boot
       # Semantics". It also serves as a target to bind mount an actually
-      # persistent machine-id onto. A symlink doesn't work here since
-      # systemd-machine-id-commit checks /etc/machine-id itself for being a
-      # mountpoint without following symlinks, so it would never commit
-      # through a symlink.
+      # persistent machine-id onto.
       environment.etc.machine-id = lib.mkDefault {
         text = "";
         mode = "0444";
