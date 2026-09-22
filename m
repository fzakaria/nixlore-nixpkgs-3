From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/fail2ban: remove direct references to `builtins`
Date: Tue, 22 Sep 2026 08:07:15 +0000
Message-ID: <565770.patch.f64571271834@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/f64571271834476579ff619d19fe552d85b96369
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 300b2c0ff265..a980992623c0 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -27,14 +27,14 @@ let
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if builtins.isString attrs.filter then attrs.filter else mkInlineFilterName name;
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
