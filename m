From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos default channel: use http instead of https
Date: Sun, 18 May 2014 18:52:13 +0000
Message-ID: <2688.patch.1186d4cf93b6@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688/commits/1186d4cf93b6cfe59d64293594c8cd358f340369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK https doesn't work in nixos-rebuild --updgrade.
I just stumbled into it on a clean install, and I think that
I heard before users complaining about errors like this.
---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index eec1b56dd717..3757bd91ee37 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -33,7 +33,7 @@ with lib;
     system.defaultChannel = mkOption {
       internal = true;
       type = types.str;
-      default = https://nixos.org/channels/nixos-14.04;
+      default = http://nixos.org/channels/nixos-14.04;
       description = "Default NixOS channel to which the root user is subscribed.";
     };
 
