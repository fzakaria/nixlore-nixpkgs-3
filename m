From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Mon, 19 Nov 2018 18:00:36 +0000
Message-ID: <50763.patch.a6369f68a183@nixpkgs.nixlore.dev>
In-Reply-To: <50763@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763/commits/a6369f68a18364f1bb2e1d3e7573498363fd3f18
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-init.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 8032b2c6d7ca..c1f5eed8a889 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -26,9 +26,14 @@ let
           printf "%s" "$channels" > /root/.nix-channels
           nix-channel --update
         fi
-
-        echo "setting configuration from EC2 user data"
-        cp "$userData" /etc/nixos/configuration.nix
+        nix-instantiate --eval-only "$userData" &> /dev/null
+        if [ $? -eq 0 ]; then
+          echo "setting configuration from EC2 user data"
+          cp "$userData" /etc/nixos/configuration.nix
+        else
+          echo "user data is not a valid Nix expression; ignoring"
+          exit
+        fi
       else
         echo "user data does not appear to be a Nix expression; ignoring"
         exit
@@ -48,7 +53,7 @@ in {
     wantedBy = [ "multi-user.target" ];
     after = [ "multi-user.target" ];
     requires = [ "network-online.target" ];
- 
+
     restartIfChanged = false;
     unitConfig.X-StopOnRemoval = false;
 
@@ -58,4 +63,3 @@ in {
     };
   };
 }
-
