From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/base: don't include dar & cabextract in ISO
Date: Wed, 23 Nov 2016 03:27:46 +0000
Message-ID: <20641.patch.ffac67fcf3e3@nixpkgs.nixlore.dev>
In-Reply-To: <20641@nixpkgs.nixlore.dev>
References: <20641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20641/commits/ffac67fcf3e3f0cc255d39f16ec4eb107703cabc
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should free up lots of space due to dependency on gnupg, which dpeends on
openldap which pull in gcc.
---
 nixos/modules/profiles/base.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 32bea97823ce..d980c298ffcf 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -42,8 +42,6 @@
     # Some compression/archiver tools.
     pkgs.unzip
     pkgs.zip
-    pkgs.dar # disk archiver
-    pkgs.cabextract
   ];
 
   # Include support for various filesystems.
