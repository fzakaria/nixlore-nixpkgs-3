From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/88] nixos/storage: Fix missing volgroupType stub
Date: Sun, 25 Dec 2016 06:09:54 +0000
Message-ID: <21403.patch.9efd3013c2ba@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/9efd3013c2babec2fb03e3ffdfef98cac31ae787
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the types are just stubs right now, but I actually forgot
volgroupType, as I didn't do tests of LVM in nixpart so far yet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index b10e56e13eab..3780ba8a625e 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -5,6 +5,7 @@ with lib;
 let
   sizeType = types.either types.int types.str;
   deviceType = types.str;
+  volgroupType = types.str;
 
   commonOptions = {
     grow = mkOption {
