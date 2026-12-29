From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muvm: Detect NixOS by checking /run/current-system instead
Date: Tue, 29 Dec 2026 07:59:36 +0000
Message-ID: <608838.patch.83df37053822@nixpkgs.nixlore.dev>
In-Reply-To: <608838@nixpkgs.nixlore.dev>
References: <608838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608838/commits/83df3705382242c02a0b70faa24f5e14749996f2
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /etc/NIXOS file does not exist with etc-overlay. Detect the more
relevant /run/muvm-host/run/current-system instead.
---
 pkgs/by-name/mu/muvm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index d96a391a9b7f..9bbff667f792 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -25,7 +25,7 @@ let
       coreutils
     ];
     text = ''
-      if [[ -f /etc/NIXOS ]]; then
+      if [[ -d /run/muvm-host/run/current-system ]]; then
         ln -s /run/muvm-host/run/current-system /run/current-system
         if [[ -d /run/muvm-host/run/opengl-driver ]]; then
            ln -s /run/muvm-host/run/opengl-driver /run/opengl-driver
