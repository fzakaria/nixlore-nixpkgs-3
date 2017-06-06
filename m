From: "David Tulig" <david.tulig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bind: add types for listen-on and listen-on-v6 options.
Date: Tue, 06 Jun 2017 20:07:35 +0000
Message-ID: <26430.patch.e13af4ec08c2@nixpkgs.nixlore.dev>
In-Reply-To: <26430@nixpkgs.nixlore.dev>
References: <26430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26430/commits/e13af4ec08c2aa44d95ad0c0e955a61e9b401106
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 7a9095d3f887..ca375c935e83 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -98,6 +98,7 @@ in
 
       listenOn = mkOption {
         default = ["any"];
+        type = types.listOf types.str;
         description = "
           Interfaces to listen on.
         ";
@@ -105,6 +106,7 @@ in
 
       listenOnIpv6 = mkOption {
         default = ["any"];
+        type = types.listOf types.str;
         description = "
           Ipv6 interfaces to listen on.
         ";
