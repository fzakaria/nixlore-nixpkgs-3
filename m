From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] make-disk-image.nix: preferLocalBuild=true
Date: Thu, 13 Oct 2016 20:29:37 +0000
Message-ID: <19529.patch.acf0ffc26809@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/acf0ffc268091c9f19b78ce96ebbdeea61046c26
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 38e53f8891a1..6f26cdfb3d7e 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -43,6 +43,7 @@ pkgs.vmTools.runInLinuxVM (
         '';
       buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
       allowSubstitutes = false;
+      preferLocalBuild = true;
       exportReferencesGraph =
         [ "closure" config.system.build.toplevel ];
       inherit postVM;
