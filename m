From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nscd: don't need to specify username
Date: Wed, 03 Jul 2019 22:45:48 +0000
Message-ID: <64268.patch.c38fa99757ba@nixpkgs.nixlore.dev>
In-Reply-To: <64268@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268/commits/c38fa99757baec0ba04c41985783b6f63a58ced2
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @arianvp for pointing out that when DynamicUser is true,
systemd defaults the value of User to be the name of the unit, which in
this case is already "nscd".
---
 nixos/modules/services/system/nscd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index cf034caa1285..d094e9893ff0 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -55,7 +55,6 @@ in
         serviceConfig =
           { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd";
             Type = "forking";
-            User = "nscd";
             DynamicUser = true;
             RuntimeDirectory = "nscd";
             PIDFile = "/run/nscd/nscd.pid";
