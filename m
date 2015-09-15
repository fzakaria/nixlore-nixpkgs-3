From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox-guest nixos module: fix VBoxService systemd service
Date: Tue, 15 Sep 2015 16:03:17 +0000
Message-ID: <9876.patch.61da075eb92c@nixpkgs.nixlore.dev>
In-Reply-To: <9876@nixpkgs.nixlore.dev>
References: <9876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9876/commits/61da075eb92c408fe806ab49394b821c684daae4
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 642ea3154b1b..15b05d4c0578 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -43,7 +43,8 @@ in
         requires = [ "dev-vboxguest.device" ];
         after = [ "dev-vboxguest.device" ];
 
-        unitConfig.ConditionVirtualization = "oracle";
+        #Deactivate for as long as "systemd-detect-virt" returns "kvm" within a VirtualBox
+        #unitConfig.ConditionVirtualization = "oracle";
 
         serviceConfig.ExecStart = "@${kernel.virtualboxGuestAdditions}/bin/VBoxService VBoxService --foreground";
       };
