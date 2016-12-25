From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/88] nixos/storage: Add defaults for clear/initlabel
Date: Sun, 25 Dec 2016 06:10:23 +0000
Message-ID: <21403.patch.d6f428c0d586@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d6f428c0d5862a05b385d7b3759efd71b4fe08e1
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet stumbled on this because I have always set these options
within test configurations.

So this now allows to set empty disk options, which is fine (after all
we just need to reference them using the storage option in fileSystems
and swapDevices).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index 3780ba8a625e..ddba145926af 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -116,6 +116,7 @@ let
   diskOptions.options = {
     clear = mkOption {
       type = types.bool;
+      default = false;
       description = ''
         Clear the partition table of this device.
       '';
@@ -123,6 +124,7 @@ let
 
     initlabel = mkOption {
       type = types.bool;
+      default = false;
       description = ''
         Create a new disk label for this device (implies
         <option>clear</option>).
