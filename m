From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/fail2ban: fix usage of `lib`
Date: Tue, 22 Sep 2026 08:07:15 +0000
Message-ID: <565770.patch.730acd3defb4@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/730acd3defb460b1d98bcf1ab3b2b27428340580
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These include wrong references to `lib.filter` (which
resulted in `filter` values consisting of a string to be
replaced by the name given to the corresponding inline
filter) and direct references to `builtins`.
---
 nixos/modules/services/security/fail2ban.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 143f47c17bcc..95e16395abaa 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -19,14 +19,14 @@ let
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if (builtins.isString lib.filter) then lib.filter else mkInlineFilterName name;
+      filter = if (lib.isString attrs.filter) then attrs.filter else mkInlineFilterName name;
     }
     // attrs.settings;
 
   fail2banConf = configFormat.generate "fail2ban.local" cfg.daemonSettings;
 
-  strJails = lib.filterAttrs (_: builtins.isString) cfg.jails;
-  attrsJails = lib.filterAttrs (_: builtins.isAttrs) cfg.jails;
+  strJails = lib.filterAttrs (_: lib.isString) cfg.jails;
+  attrsJails = lib.filterAttrs (_: lib.isAttrs) cfg.jails;
 
   jailConf =
     let
