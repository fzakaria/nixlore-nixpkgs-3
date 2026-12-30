From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: only print debug output if verbose > 1
Date: Wed, 30 Dec 2026 20:16:13 +0000
Message-ID: <609560.patch.8ded91a02c5c@nixpkgs.nixlore.dev>
In-Reply-To: <609560@nixpkgs.nixlore.dev>
References: <609560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609560/commits/8ded91a02c5c218cc1f152c094154e1c77429b26
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
index 91e71e39ab5f..7faba17458d6 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
@@ -257,7 +257,7 @@ def parse_args(
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)
 
     # verbose affects both nix commands and this script, debug only this script
-    if args.v or args.debug:
+    if args.v > 1 or args.debug:
         logger.setLevel(logging.DEBUG)
 
     if args.action == Action.DRY_RUN.value:
