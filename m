From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/polkit: use tmpfiles to clean old dirs
Date: Sun, 30 Sep 2018 18:43:10 +0000
Message-ID: <47563.patch.ae3d3b0fffe4@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563/commits/ae3d3b0fffe4827a7f126368e01fd8c2c8a4c7fe
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These don't need to get cleaned up during activation; that can wait
until systemd-tmpfiles-setup runs.
---
 nixos/modules/security/polkit.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 04685f2c9ea1..7f1de81d5b70 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -88,11 +88,11 @@ in
       "polkit-agent-helper-1".source = "${pkgs.polkit.out}/lib/polkit-1/polkit-agent-helper-1";
     };
 
-    system.activationScripts.polkit =
-      ''
-        # Probably no more needed, clean up
-        rm -rf /var/lib/{polkit-1,PolicyKit}
-      '';
+    systemd.tmpfiles.rules = [
+      # Probably no more needed, clean up
+      "R /var/lib/polkit-1"
+      "R /var/lib/PolicyKit"
+    ];
 
     users.users.polkituser = {
       description = "PolKit daemon";
