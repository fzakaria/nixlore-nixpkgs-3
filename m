From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: change group from nogroup to syncthing
Date: Thu, 23 Nov 2017 21:30:10 +0000
Message-ID: <31990.patch.edc41a375da6@nixpkgs.nixlore.dev>
In-Reply-To: <31990@nixpkgs.nixlore.dev>
References: <31990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31990/commits/edc41a375da6c357a48bbd5228a6a32a8b48eddb
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Files should not be owned by nogroup. The syncthing group already exist,
let's use it.
---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index dcdc203bdc62..2d25c592ba88 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -39,7 +39,7 @@ in {
 
       group = mkOption {
         type = types.string;
-        default = "nogroup";
+        default = "syncthing";
         description = ''
           Syncthing will be run under this group (group will not be created if it doesn't exist.
           This can be your user name).
