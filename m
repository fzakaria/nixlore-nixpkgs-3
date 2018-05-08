From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] trying forking instead
Date: Tue, 08 May 2018 02:30:25 +0000
Message-ID: <40160.patch.534159a403b1@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160/commits/534159a403b19f591c1585836afe2d96a54d794f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/telnet.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
index 7fc527e42c91..ea0d0ae8e6f3 100644
--- a/nixos/modules/services/web-servers/telnet.nix
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -52,7 +52,8 @@ in {
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -F";
+        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port}";
+        Type="forking";
         User = "telnetd";
         Group = "telnetd";
         AmbientCapabilities = "cap_net_bind_service";
