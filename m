From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: only print debug output if verbose > 1
Date: Wed, 30 Dec 2026 20:16:13 +0000
Message-ID: <609560.patch.27cd8e1a03eb@nixpkgs.nixlore.dev>
In-Reply-To: <609560@nixpkgs.nixlore.dev>
References: <609560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609560/commits/27cd8e1a03eb0ba806bd9dba0e33a6e064df03e8
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md           | 2 ++
 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..28902a7d13da 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -143,6 +143,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `nixos-rebuild` now only prints debug output if `-vv` or `--debug` are given (previously `-v` would suffice).
+
 - [](#opt-services.bootvine.kmscon.enable) runs bootvine inside kmscon in the initrd, in stage 2 and at shutdown, so it draws with a TrueType font from [](#opt-services.kmscon.config) and [](#opt-fonts.packages). It defaults to [](#opt-services.kmscon.enable).
 
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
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
