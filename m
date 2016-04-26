From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] That previous change broke the JSON for the sensu server. Reverted.
Date: Tue, 26 Apr 2016 09:01:21 +0000
Message-ID: <14995.patch.7e0e5c9abaf0@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/7e0e5c9abaf0c3952a85255aca799a6b668965da
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/services/sensu/server.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/services/sensu/server.nix b/nixos/modules/flyingcircus/services/sensu/server.nix
index 9679ef6337fe..44fdc243698a 100644
--- a/nixos/modules/flyingcircus/services/sensu/server.nix
+++ b/nixos/modules/flyingcircus/services/sensu/server.nix
@@ -15,8 +15,7 @@ let
     { password = ""; } { password = ""; } sensu_clients).password;
 
   directory_handler = ''
-    ${pkgs.fcmanage}/bin/fc-monitor \
-      --enc ${config.flyingcircus.enc_path} handle-result
+    ${pkgs.fcmanage}/bin/fc-monitor --enc ${config.flyingcircus.enc_path} handle-result
   '';
 
   sensu_server_json = pkgs.writeText "sensu-server.json"
