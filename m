From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] make-disk-image.nix: build locally as image may be big
Date: Thu, 05 Nov 2015 18:47:06 +0000
Message-ID: <10839.patch.f3849e244513@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/f3849e2445139b9f3269a70009c118bc8d670b0d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 62728c8ac761..6a3ee897ae21 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -36,6 +36,7 @@ pkgs.vmTools.runInLinuxVM (
           mv closure xchg/
         '';
       buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
+      allowSubstitutes = false;
       exportReferencesGraph =
         [ "closure" config.system.build.toplevel ];
       inherit postVM;
