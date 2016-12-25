From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/88] nixos/tests/storage: Always show stdout of nixpart
Date: Sun, 25 Dec 2016 06:10:30 +0000
Message-ID: <21403.patch.37ca379834a6@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/37ca379834a616304df70533f7b2723c98e170c2
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now we have a print() at the end of the realize() function within
nixpart, which is going to print the device tree to stdout.

While I could print it to stderr instead it nevertheless make sense to
always show all the results from nixpart, regardless of whether it has
failed or not.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 5b686ddeca13..8759a06490fa 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -51,7 +51,7 @@ let
       }
 
       sub nixpart {
-        $machine->succeed("nixpart -v --xml /etc/storage.xml");
+        $machine->succeed('nixpart -v --xml /etc/storage.xml >&2');
         ensureSanity;
       }
 
