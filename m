From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] make-disk-image.nix: preferLocalBuild=true
Date: Thu, 05 Nov 2015 18:47:08 +0000
Message-ID: <10839.patch.445d34c87af6@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/445d34c87af63d8f3e46c80a2d3147ada91347d2
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 6a3ee897ae21..4a6e52768f23 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -37,6 +37,7 @@ pkgs.vmTools.runInLinuxVM (
         '';
       buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
       allowSubstitutes = false;
+      preferLocalBuild = true;
       exportReferencesGraph =
         [ "closure" config.system.build.toplevel ];
       inherit postVM;
