From: "Esteve Fernandez" <33620+esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update nixos/modules/services/misc/tangled-spindle.nix
Date: Mon, 21 Dec 2026 22:08:51 +0000
Message-ID: <605737.patch.9a38884d04b2@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/9a38884d04b2fc17c9ae6a5fd0e7fc81f307c26c
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 nixos/modules/services/misc/tangled-spindle.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tangled-spindle.nix b/nixos/modules/services/misc/tangled-spindle.nix
index 955077456ae5..f8414d9a8d56 100644
--- a/nixos/modules/services/misc/tangled-spindle.nix
+++ b/nixos/modules/services/misc/tangled-spindle.nix
@@ -52,7 +52,7 @@ let
       set +a
     ''}
     if [ "$(id -u)" = 0 ]; then
-      exec ${pkgs.util-linux}/bin/runuser -u ${lib.escapeShellArg cfg.user} -- ${lib.getExe cfg.package} "$@"
+      exec ${lib.getExe' pkgs.util-linux "runuser"} -u ${lib.escapeShellArg cfg.user} -- ${lib.getExe cfg.package} "$@"
     fi
     exec ${lib.getExe cfg.package} "$@"
   '';
