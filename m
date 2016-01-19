From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] activation-script module: use env-friendly for /usr/bin/env
Date: Tue, 19 Jan 2016 12:42:30 +0000
Message-ID: <12474.patch.c1fb6371531f@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474/commits/c1fb6371531f962afa0e40fc409298cad9a135b7
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/bin/env never ends up in PATH, and is only used for shebang lines.
Shebang lines only permit passing a single argument (the executable)
to env, and definitely don't require full GNU coreutils env(1).
This replaces it with a minimal, small (21K) statically-linked binary.
---
 nixos/modules/system/activation/activation-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 02b3e25a313d..ef6d46c64992 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -131,7 +131,7 @@ in
     system.activationScripts.usrbinenv =
       ''
         mkdir -m 0755 -p /usr/bin
-        ln -sfn ${pkgs.coreutils}/bin/env /usr/bin/.env.tmp
+        ln -sfn ${pkgs.env-friendly}/bin/env /usr/bin/.env.tmp
         mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
       '';
 
