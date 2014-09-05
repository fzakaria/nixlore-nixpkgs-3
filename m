From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diod: fix service
Date: Fri, 05 Sep 2014 12:40:40 +0000
Message-ID: <3977.patch.00887dc3f8a4@nixpkgs.nixlore.dev>
In-Reply-To: <3977@nixpkgs.nixlore.dev>
References: <3977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3977/commits/00887dc3f8a406b0aefdea28099e7f55a99c608a
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/diod.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/diod.nix b/nixos/modules/services/network-filesystems/diod.nix
index 1ab5f52d438c..7de7acaa4a08 100644
--- a/nixos/modules/services/network-filesystems/diod.nix
+++ b/nixos/modules/services/network-filesystems/diod.nix
@@ -31,7 +31,7 @@ in
 
       listen = mkOption {
         type = types.listOf types.str;
-        default = [ ];
+        default = [ "0.0.0.0:564" ];
         description = ''
           [ "IP:PORT" [,"IP:PORT",...] ]
           List the interfaces and ports that diod should listen on.
@@ -39,7 +39,7 @@ in
       };
 
       exports = mkOption {
-        type = types.listOf types.path;
+        type = types.listOf types.str;
         default = [];
         description = ''
           List the file systems that clients will be allowed to mount. All paths should
@@ -152,7 +152,8 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.diod}/sbin/diod -c ${diodConfig}";
+        ExecStart = "${pkgs.diod}/sbin/diod -f -c ${diodConfig}";
+        Capabilities = "cap_net_bind_service+=ep";
       };
     };
   };
