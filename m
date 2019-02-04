From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] PR feedback: leave ExecReload undefined
Date: Mon, 04 Feb 2019 08:41:59 +0000
Message-ID: <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/258d05d543fb03c6785da46b6893de14ced84266
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/docker-containers.nix       | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 5a8d02c21559..7cf871cc3bac 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -191,7 +191,23 @@ let
       ExecStartPre = "-${pkgs.docker}/bin/docker rm -f %n";
       ExecStop = "${pkgs.docker}/bin/docker stop %n";
       ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
-      ExecReload = "${pkgs.docker}/bin/docker restart %n";
+
+      ### There is no generalized way of supporting `reload` for docker
+      ### containers. Some containers may respond well to SIGHUP sent to their
+      ### init process, but it is not guaranteed; some apps have other reload
+      ### mechanisms, some don't have a reload signal at all, and some docker
+      ### images just have broken signal handling.  The best compromise in this
+      ### case is probably to leave ExecReload undefined, so `systemctl reload`
+      ### will at least result in an error instead of potentially undefined
+      ### behaviour.
+      ###
+      ### Advanced users can still override this part of the unit to implement
+      ### a custom reload handler, since the result of all this is a normal
+      ### systemd service from the perspective of the NixOS module system.
+      ###
+      # ExecReload = ...;
+      ###
+
       TimeoutStartSec = 0;
       TimeoutStopSec = 120;
       Restart = "always";
