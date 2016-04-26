From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] Start using local ntp servers, switch to chrony.
Date: Tue, 26 Apr 2016 09:01:35 +0000
Message-ID: <14995.patch.da1cbe8d0ad1@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/da1cbe8d0ad17cd339286495c332ccd5fc7560cb
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flyingcircus/infrastructure/fcio/default.nix       |  6 ++++++
 nixos/modules/flyingcircus/static/default.nix          | 10 ++++++++++
 2 files changed, 16 insertions(+)

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 7d06449a7ba3..21a494bbd15c 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -121,4 +121,10 @@ in
       fi
     '';
   };
+
+  # Configure time keeping;
+  services.ntp.enable = false;
+  services.chrony.enable = true;
+  services.chrony.servers = config.flyingcircus.static.ntpservers.${config.flyingcircus.enc.parameters.location};
+
 }
diff --git a/nixos/modules/flyingcircus/static/default.nix b/nixos/modules/flyingcircus/static/default.nix
index 02a70e48ca13..d6cc7e12ed92 100644
--- a/nixos/modules/flyingcircus/static/default.nix
+++ b/nixos/modules/flyingcircus/static/default.nix
@@ -41,5 +41,15 @@ with lib;
       rzrl1 = ["172.24.32.3" "172.24.48.4"];
       whq = ["212.122.41.143" "212.122.41.169"];
     };
+
+    flyingcircus.static.ntpservers = {
+      # Those are the routers and ceph mons. This needs to move to the
+      # directory service discovery.
+      dev = [ "selma" "barney" "eddie" "sherri" "cartman02" "patty"];
+      rzob = [ "carme" "cartman07" "cartman11" "kenny00" "cartman12" "kenny01" "cartman10" "iocaste" "cartman13" "cartman08" "cartman06" ];
+      rzrl1 = [ "kyle04" "kenny03" "kenny02" "cartman04" "cartman05" ];
+      whq = [ "barbrady01" "cartman00" "kyle03" "terri" "edna" "hibbert" "bob" "lou" ];
+    };
+
   };
 }
