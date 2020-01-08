From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/desktops/deepin: enable dconf
Date: Wed, 08 Jan 2020 01:05:19 +0000
Message-ID: <77293.patch.0e27f2b26325@nixpkgs.nixlore.dev>
In-Reply-To: <77293@nixpkgs.nixlore.dev>
References: <77293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77293/commits/0e27f2b2632506378b2a2803fd9c02fea32b395f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 931bac58aceb..a69ca8573a74 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -30,6 +30,8 @@
   config = lib.mkMerge [
 
     (lib.mkIf config.services.deepin.core.enable {
+      programs.dconf.enable = true;
+
       environment.systemPackages = [
         pkgs.deepin.dde-api
         pkgs.deepin.dde-calendar
