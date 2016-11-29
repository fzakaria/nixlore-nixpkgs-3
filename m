From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fix/asterisk-module: correction of skel copy
Date: Tue, 29 Nov 2016 10:28:24 +0000
Message-ID: <20788.patch.077db59ad057@nixpkgs.nixlore.dev>
In-Reply-To: <20788@nixpkgs.nixlore.dev>
References: <20788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20788/commits/077db59ad05769437428ddb34bb8fe3654a86c6a
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 071b8f3c3eb3..0da195980339 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -201,6 +201,8 @@ in
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.asterisk ];
+
     users.extraUsers.asterisk =
       { name = asteriskUser;
         group = asteriskGroup;
@@ -227,7 +229,7 @@ in
           # TODO: Make exceptions for /var directories that likely should be updated
           if [ ! -e "$d" ]; then
             mkdir -p "$d"
-            cp --recursive ${pkgs.asterisk}/"$d" "$d"
+            cp --recursive ${pkgs.asterisk}/"$d"/* "$d"/
             chown --recursive ${asteriskUser}:${asteriskGroup} "$d"
             find "$d" -type d | xargs chmod 0755
           fi
