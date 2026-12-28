From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] OVMF-xen: remove redundant structuredAttrs
Date: Mon, 28 Dec 2026 03:15:02 +0000
Message-ID: <608323.patch.64ea8aea38af@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/64ea8aea38af7ceea3ecf5c6387b99381e51fb3e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031502._GxbT8aHLrgOavsfPdO5Va7hyUNXS76TXLYYyGvlN1Y@z>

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
