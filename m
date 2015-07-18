From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:29 +0000
Message-ID: <8881.patch.3d839a94bfcb@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/3d839a94bfcbdb0fa0dccec864a24deabe25760e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nfs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 6b30104b0833..e02e98887938 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     ''
       for i in "tests/"*.sh
       do
-        sed -i "$i" -e's|/bin/bash|/bin/sh|g'
+        sed -i "$i" -e's|/bin/bash|${stdenv.shell}|g'
         chmod +x "$i"
       done
       sed -i s,/usr/sbin,$out/sbin, utils/statd/statd.c
