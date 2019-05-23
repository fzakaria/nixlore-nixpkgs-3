From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/80] Enable runit firewall service
Date: Thu, 23 May 2019 20:54:56 +0000
Message-ID: <61972.patch.0e097da96e7c@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/0e097da96e7cb8e19d09f5e2e782e115580fbbe8
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 86463f276c65..c09f9eb39b9a 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -544,6 +544,14 @@ in
                      message = "This kernel does not support rpfilter"; }
                  ];
 
+    runit.services.firewall = {
+      path = [ pkgs.iptables ] ++ cfg.extraPackages;
+
+      script = "${startScript}";
+      oneshot = true;
+      # TODO stop, restart
+    };
+
     systemd.services.firewall = {
       description = "Firewall";
       wantedBy = [ "sysinit.target" ];
