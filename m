From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] Enable fontconfig.
Date: Tue, 26 Apr 2016 09:01:03 +0000
Message-ID: <14995.patch.644ec21e5d2b@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/644ec21e5d2b793668293e4b0c447e2a170f1d44
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 1f08e42d7201..5cd565b0bd93 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -131,8 +131,8 @@ in
 
     '';
 
-    environment.noXlibs = true;
     sound.enable = false;
+    fonts.fontconfig.enable = true;
 
     environment.systemPackages = with pkgs; [
         atop
