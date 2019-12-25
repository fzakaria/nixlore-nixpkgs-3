From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make docker-containers restart policy configurable
Date: Wed, 25 Dec 2019 01:10:08 +0000
Message-ID: <76479.patch.6cf23258e6cb@nixpkgs.nixlore.dev>
In-Reply-To: <76479@nixpkgs.nixlore.dev>
References: <76479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76479/commits/6cf23258e6cbf33e2b325089cbf99d8cc8ff9eb1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A user might not want a container to always be restarted and this option allows
them to freely choose between the restart policies that upstream systemd
provides as of version 243.
The previous default behavior of "always" is preserved.
---
 nixos/modules/virtualisation/docker-containers.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 59b0943f591f..0cd98ef4ee52 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -161,6 +161,15 @@ let
             ["--network=host"]
           '';
         };
+        restart = mkOption {
+          type = types.enum [ "no" "on-success" "on-failure" "on-abnormal" "on-watchdog" "on-abort" "always" ];
+          default = "always";
+          description = ''
+            When to restart the container.
+            See <citerefentry><refentrytitle>systemd.service</refentrytitle>
+            <manvolnum>5</manvolnum></citerefentry> for more info.
+            '';
+        };
       };
     };
 
@@ -207,7 +216,7 @@ let
 
       TimeoutStartSec = 0;
       TimeoutStopSec = 120;
-      Restart = "always";
+      Restart = container.restart;
     };
   };
 
