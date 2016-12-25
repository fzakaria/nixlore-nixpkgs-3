From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/88] nixos/tests/storage: Show stdout of nixpart -m
Date: Sun, 25 Dec 2016 06:10:58 +0000
Message-ID: <21403.patch.acc1c0b3e45b@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/acc1c0b3e45b1399bff64ab65a6fc4d8bb4936a2
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to know the messages printed to stdout regardless of whether
nixpart -m has failed or not, primarily because it makes debugging
easier (just adding "print(something)" should suffice).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index ef94398933a1..43cc6f181b5b 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -92,7 +92,7 @@ let
             die;
           }
           # Try to remount with nixpart
-          $machine->succeed("nixpart -vm --json /etc/nixpart.json");
+          $machine->succeed('nixpart -vm --json /etc/nixpart.json >&2');
           ensureMountPoint("/mnt");
           # Check if our beloved canaries are dead
           chomp $canaries;
