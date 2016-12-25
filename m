From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/88] nixos/tests/storage: Rename --from-xml to --xml
Date: Sun, 25 Dec 2016 06:10:25 +0000
Message-ID: <21403.patch.fa05131461d7@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/fa05131461d723062ca90c5797c7be8327a41da9
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed this in aszlig/nixpart@7529c47b05974500b4aaaff4e6644f03900061fe.

So let's fix it here :-)

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 77c851ff5f9d..4ca07bd174ad 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -51,7 +51,7 @@ let
       }
 
       sub nixpart {
-        $machine->succeed("nixpart -v --from-xml /etc/storage.xml");
+        $machine->succeed("nixpart -v --xml /etc/storage.xml");
         ensureSanity;
       }
 
@@ -94,7 +94,7 @@ let
             die;
           }
           # Try to remount with nixpart
-          $machine->succeed("nixpart -vm --from-xml /etc/storage.xml");
+          $machine->succeed("nixpart -vm --xml /etc/storage.xml");
           ensureMountPoint("/mnt");
           # Check if our beloved canaries are dead
           chomp $canaries;
