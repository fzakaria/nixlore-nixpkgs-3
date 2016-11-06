From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslog-ng: make sure the service activates
Date: Sun, 06 Nov 2016 12:10:19 +0000
Message-ID: <20211.patch.c40ff6d98cd3@nixpkgs.nixlore.dev>
In-Reply-To: <20211@nixpkgs.nixlore.dev>
References: <20211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20211/commits/c40ff6d98cd3592379e3d62aa9781d5644d2cad2
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #20153
---
 nixos/modules/services/logging/syslog-ng.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
index 21be286a6e98..fd6ab7d46066 100644
--- a/nixos/modules/services/logging/syslog-ng.nix
+++ b/nixos/modules/services/logging/syslog-ng.nix
@@ -82,9 +82,9 @@ in {
       description = "syslog-ng daemon";
       preStart = "mkdir -p /{var,run}/syslog-ng";
       wantedBy = [ "multi-user.target" ];
-      after = [ "multi-user.target" ]; # makes sure hostname etc is set
+      after = [ "network.target" ]; # makes sure hostname etc is set
       serviceConfig = {
-        Type = "notify";
+        Type = "simple";
         StandardOutput = "null";
         Restart = "on-failure";
         ExecStart = "${cfg.package}/sbin/syslog-ng ${concatStringsSep " " syslogngOptions}";
