From: "lillecarl" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frr: keep networkd from removing zebra's routes
Date: Sun, 20 Dec 2026 11:44:39 +0000
Message-ID: <605041.patch.ebdc60202010@nixpkgs.nixlore.dev>
In-Reply-To: <605041@nixpkgs.nixlore.dev>
References: <605041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605041/commits/ebdc602020100f9a56fc25b4d6677c63c1571504
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frr.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
index 73c194ac060c..4329988cf43a 100644
--- a/nixos/modules/services/networking/frr.nix
+++ b/nixos/modules/services/networking/frr.nix
@@ -277,6 +277,14 @@ in
 
       systemd.tmpfiles.rules = [ "d /run/frr 0755 frr frr -" ];
 
+      # networkd removes the routes and nexthops it did not configure each time it
+      # configures a link, zebra's among them, and zebra does not always install
+      # them again.
+      systemd.network.config.networkConfig = {
+        ManageForeignRoutes = lib.mkDefault false;
+        ManageForeignNextHops = lib.mkDefault false;
+      };
+
       systemd.services.frr = {
         description = "FRRouting";
         documentation = [ "https://frrouting.readthedocs.io/en/latest/setup.html" ];
