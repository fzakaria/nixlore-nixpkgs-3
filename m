From: "Florian Baumann" <flo@noqqe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlmmj: Fixed postfix config items to make module work again
Date: Fri, 04 Sep 2015 17:52:45 +0000
Message-ID: <9661.patch.935d0e858e35@nixpkgs.nixlore.dev>
In-Reply-To: <9661@nixpkgs.nixlore.dev>
References: <9661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9661/commits/935d0e858e35f308a3cdf79a5384b9f834782861
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mlmmj.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/mlmmj.nix b/nixos/modules/services/mail/mlmmj.nix
index 5843a6745f58..08ed4d232a18 100644
--- a/nixos/modules/services/mail/mlmmj.nix
+++ b/nixos/modules/services/mail/mlmmj.nix
@@ -96,8 +96,9 @@ in
       extraAliases = concatMapStrings (alias cfg.listDomain) cfg.mailLists;
 
       extraConfig = ''
-        transport = hash:${stateDir}/transports
-        virtual = hash:${stateDir}/virtuals
+        transport_maps = hash:${stateDir}/transports
+        virtual_alias_maps = hash:${stateDir}/virtuals
+        propagate_unmatched_extensions = virtual
       '';
     };
 
