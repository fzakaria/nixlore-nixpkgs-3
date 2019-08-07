From: "Alex Guzman" <alex@guzman.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] roon-server: disable DynamicUser
Date: Wed, 07 Aug 2019 19:05:07 +0000
Message-ID: <66291.patch.8becc897ea85@nixpkgs.nixlore.dev>
In-Reply-To: <66291@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291/commits/8becc897ea85bcd9e7c6a2953899ed863b4990fd
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DynamicUser currently breaks the backup functionality provided by roon,
as the roon server cannot write to non-canonical directories and the
recycled UIDs/GIDs would make managing permissions for the directory
impossible. On top of that, it would break the ability to manage the
local music library files (as it would not be able to delete them).
---
 nixos/modules/services/audio/roon-server.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
index 9562ad1b164e..a1683a24c10f 100644
--- a/nixos/modules/services/audio/roon-server.nix
+++ b/nixos/modules/services/audio/roon-server.nix
@@ -33,9 +33,7 @@ in {
       serviceConfig = {
         ExecStart = "${pkgs.roon-server}/opt/start.sh";
         LimitNOFILE = 8192;
-        DynamicUser = true;
         SupplementaryGroups = "audio";
-        StateDirectory = name;
       };
     };
     
