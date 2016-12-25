From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/88] nixos/test/storage: Fix reference to kickstart
Date: Sun, 25 Dec 2016 06:09:57 +0000
Message-ID: <21403.patch.4a1ac1191094@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/4a1ac119109475b8d8c16da5ec1c2fbe1c0dc74e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have renamed the function to nixpart() already, so let's make sure we
rename it accordingly.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 813a56493ece..24b25531c15c 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -272,7 +272,7 @@ in {
 
     }
 
-    sub kickstart {
+    sub nixpart {
       $machine->copyFileFromHost($_[0], "/storage.nix");
       $machine->succeed("nixpart -v /storage.nix");
       ensureSanity;
@@ -316,7 +316,7 @@ in {
           die;
         }
         # Try to remount with nixpart
-        $machine->succeed("nixpart -vm /kickstart");
+        $machine->succeed("nixpart -vm /storage.nix");
         ensureMountPoint("/mnt");
         # Check if our beloved canaries are dead
         chomp $canaries;
