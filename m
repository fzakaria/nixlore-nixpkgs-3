From: "Daniel Hirschberger" <daniel.hirschberger+git@rub.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnupg: Add gpg to systemPackages
Date: Sat, 24 Aug 2019 19:38:22 +0000
Message-ID: <67409.patch.9a6adc161906@nixpkgs.nixlore.dev>
In-Reply-To: <67409@nixpkgs.nixlore.dev>
References: <67409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67409/commits/9a6adc16190655d35706123436c105ffe3a7565e
X-GitHub-Login: duhirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index 9618d61a1f5b..bcbc994efe9b 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -83,7 +83,8 @@ in
     systemd.user.sockets.dirmngr = mkIf cfg.dirmngr.enable {
       wantedBy = [ "sockets.target" ];
     };
-
+    
+    environment.systemPackages = with pkgs; [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
     environment.interactiveShellInit = ''
