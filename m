From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activation-script: add libc to path to provide nscd when needed
Date: Wed, 31 Oct 2018 12:06:31 +0000
Message-ID: <49513.patch.8c717a5701c7@nixpkgs.nixlore.dev>
In-Reply-To: <49513@nixpkgs.nixlore.dev>
References: <49513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49513/commits/8c717a5701c780cf7fb95a553fb5a7e81eccd080
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/activation-script.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 0ed7c0f53eb9..74c150a848d1 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -22,6 +22,7 @@ let
       gnugrep
       findutils
       getent
+      stdenv.cc.libc # nscd in update-users-groups.pl
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
