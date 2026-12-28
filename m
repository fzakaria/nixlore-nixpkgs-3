From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] OVMF-xen: remove redundant structuredAttrs
Date: Mon, 28 Dec 2026 03:15:02 +0000
Message-ID: <608323.patch.d89b4d71d64a@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/d89b4d71d64ad6434dbfe5b5dcb7437eaf4808b3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/OVMF-xen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-xen/package.nix b/pkgs/by-name/ov/OVMF-xen/package.nix
index 2b985e22c141..f6e741e89fb1 100644
--- a/pkgs/by-name/ov/OVMF-xen/package.nix
+++ b/pkgs/by-name/ov/OVMF-xen/package.nix
@@ -6,8 +6,6 @@
   metaPlatforms = builtins.filter (lib.hasPrefix "x86_64-") OVMF.meta.platforms;
 }).overrideAttrs
   (oldAttrs: {
-    __structuredAttrs = true;
-
     pname = "OVMF-xen";
 
     meta = oldAttrs.meta // {
