From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] rutorrent: make rtorrent rpc group configurable
Date: Mon, 20 Apr 2020 14:12:24 +0000
Message-ID: <85613.patch.407381539e14@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/407381539e1440216e1009eb392e172d0e618b44
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/rtorrent.nix   | 10 +++++++++-
 nixos/modules/services/web-apps/rutorrent.nix |  4 +---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index dd7df623c739..a70961fde09f 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -76,6 +76,14 @@ in {
       '';
     };
 
+    rpcGroup = mkOption {
+      type = types.str;
+      default = "rtorrent";
+      description = ''
+        The group owning the RPC socket.
+      '';
+    };
+
     configText = mkOption {
       type = types.lines;
       default = "";
@@ -176,7 +184,7 @@ in {
 
       # XMLRPC
       scgi_local = (cfg.rpcsock)
-      schedule = scgi_group,0,0,"execute.nothrow=chown,\":rtorrent\",(cfg.rpcsock)"
+      schedule = scgi_group,0,0,"execute.nothrow=chown,\":${cfg.rpcGroup}\",(cfg.rpcsock)"
       schedule = scgi_permission,0,0,"execute.nothrow=chmod,\"g+w,o=\",(cfg.rpcsock)"
     '';
 
diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index d54e22cfb8bd..f1055f8c776d 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -287,9 +287,7 @@ in {
           '';
         };
 
-        services.rtorrent.configText = ''
-          schedule = scgi_group,0,0,"execute.nothrow=chown,\":nginx\",(cfg.rpcsock)"
-        '';
+        services.rtorrent.rpcGroup = "nginx";
       })
     ]))
   ]);
