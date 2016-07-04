From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: throw an error on invalid shell package
Date: Mon, 04 Jul 2016 14:13:01 +0000
Message-ID: <16703.patch.6df0bff9085d@nixpkgs.nixlore.dev>
In-Reply-To: <16703@nixpkgs.nixlore.dev>
References: <16703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16703/commits/6df0bff9085d8067a123be5f0f435ad7bbed6d25
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All shell packages must export the shellPath passthru
---
 nixos/lib/utils.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 871fbb121d03..40d0854d968d 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -12,6 +12,8 @@ rec {
   toShellPath = shell:
     if types.shellPackage.check shell then
       "/run/current-system/sw${shell.shellPath}"
+    else if types.package.check shell then
+      throw "${shell} is not a shell package"
     else
       shell;
 }
