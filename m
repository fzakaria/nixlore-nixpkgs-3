From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: hardcode HEXDATE
Date: Wed, 18 Mar 2020 09:38:14 +0000
Message-ID: <82839.patch.c9c0277e0a63@nixpkgs.nixlore.dev>
In-Reply-To: <82839@nixpkgs.nixlore.dev>
References: <82839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839/commits/c9c0277e0a63fdacdb7c689115c4fe21a1eac572
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of many steps needed for syslinux reproducibility.
---
 pkgs/os-specific/linux/syslinux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index ed901b21ac11..2930666d6d36 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation {
     "DATADIR=$(out)/share"
     "MANDIR=$(out)/share/man"
     "PERL=perl"
+    "HEXDATE=0x00000000" # hardcode HEXDATE to improve reproducibility
     "bios"
   ];
 
