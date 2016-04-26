From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Fix sensu server-side references to plugins.
Date: Tue, 26 Apr 2016 09:00:43 +0000
Message-ID: <14995.patch.02195be8203c@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/02195be8203c78e6ee4debd86217b6ce3ddc9dd5
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/services/sensu/server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/services/sensu/server.nix b/nixos/modules/flyingcircus/services/sensu/server.nix
index b4de89e3f84e..13223139a4c1 100644
--- a/nixos/modules/flyingcircus/services/sensu/server.nix
+++ b/nixos/modules/flyingcircus/services/sensu/server.nix
@@ -35,7 +35,7 @@ let
       "handlers": {
         "mailer": {
           "type": "pipe",
-          "command": "${pkgs.sensu_plugins}/bin/handler-mailer.rb"
+          "command": "${pkgs.sensu}/bin/handler-mailer.rb"
         },
         "directory": {
           "type": "pipe",
@@ -159,7 +159,7 @@ in {
 
     systemd.services.sensu-server = {
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.sensu pkgs.sensu_plugins pkgs.openssl pkgs.bash pkgs.mailutils ];
+      path = [ pkgs.sensu pkgs.openssl pkgs.bash pkgs.mailutils ];
       requires = [
         "rabbitmq.service"
         "redis.service"
