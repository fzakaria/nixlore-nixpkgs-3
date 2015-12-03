From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system-path: allow installing multilib glibc
Date: Thu, 03 Dec 2015 15:00:01 +0000
Message-ID: <11430.patch.1eec9c6505c9@nixpkgs.nixlore.dev>
In-Reply-To: <11430@nixpkgs.nixlore.dev>
References: <11430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11430/commits/1eec9c6505c9c56c29554020b7a07f33d7fc05d8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index e14e4cf13147..f5f1720c24aa 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,7 +19,7 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      pkgs.glibc # for ldd, getent
+      (if config.environment.multilibGlibc then pkgs.glibc_multi else pkgs.glibc) # for ldd, getent
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
@@ -80,6 +80,12 @@ in
         description = "List of package outputs to be symlinked into <filename>/run/current-system/sw</filename>.";
       };
 
+      multilibGlibc = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Install multilib version of Glibc into system path";
+      };
+
     };
 
     system = {
