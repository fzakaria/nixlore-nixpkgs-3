From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: provide user feedback when nixos install begins.
Date: Sat, 03 Nov 2018 13:10:00 +0000
Message-ID: <49688.patch.c26a016c8886@nixpkgs.nixlore.dev>
In-Reply-To: <49688@nixpkgs.nixlore.dev>
References: <49688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49688/commits/c26a016c88865598afa3a5d2e1d7611d502e242f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it might take a while before the actual download start
because of evaluation and checking the binary cache,
we should give the user give an status update that our script actually continues.
Noticed in this review: https://www.youtube.com/watch?v=QujRHErFG4w
---
 nixos/modules/installer/tools/nixos-install.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index defc46ad2a72..22ab286a61df 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -101,6 +101,7 @@ fi
 # Set the system profile to point to the configuration. TODO: combine
 # this with the previous step once we have a nix-env replacement with
 # a progress bar.
+echo "installing system..."
 nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
         --extra-substituters "$sub" \
         -p $mountPoint/nix/var/nix/profiles/system --set "$system"
