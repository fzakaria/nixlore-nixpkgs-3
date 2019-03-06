From: "Julien Moutinho" <julm+nix@autogeree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/83] rmilter: fix inetSocket
Date: Wed, 06 Mar 2019 07:43:03 +0000
Message-ID: <56935.patch.5e8b8b44e6e2@nixpkgs.nixlore.dev>
In-Reply-To: <56935@nixpkgs.nixlore.dev>
References: <56935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56935/commits/5e8b8b44e6e298e9a28d5409b0a6c517c75588ef
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv6 address has to be between [] and the port after.

(cherry picked from commit 2a61c058c61b38ad358f7c05bf7a8aa53348c0a3)
---
 nixos/modules/services/mail/rmilter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
index 492c64583219..466365b6b305 100644
--- a/nixos/modules/services/mail/rmilter.nix
+++ b/nixos/modules/services/mail/rmilter.nix
@@ -8,7 +8,7 @@ let
   postfixCfg = config.services.postfix;
   cfg = config.services.rmilter;
 
-  inetSocket = addr: port: "inet:[${toString port}@${addr}]";
+  inetSocket = addr: port: "inet:${addr}:${toString port}";
   unixSocket = sock: "unix:${sock}";
 
   systemdSocket = if cfg.bindSocket.type == "unix" then cfg.bindSocket.path
@@ -97,7 +97,7 @@ in
 
       bindSocket.address = mkOption {
         type = types.str;
-        default = "::1";
+        default = "[::1]";
         example = "0.0.0.0";
         description = ''
           Inet address to listen on.
