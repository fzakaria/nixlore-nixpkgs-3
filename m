From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove default value for nixpkgs.system
Date: Wed, 07 Aug 2019 13:35:21 +0000
Message-ID: <66273.patch.7c375966f0d7@nixpkgs.nixlore.dev>
In-Reply-To: <66273@nixpkgs.nixlore.dev>
References: <66273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66273/commits/7c375966f0d7d6db2ae05039fc4ff960d831bc17
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using "builtins.currentSystem" doesn't work in pure evaluation mode,
and even when it's explicitly set (which it always is, in
nixos/lib/eval-config.nix), it breaks manual generation because the
manual tries to render the default value.

(cherry picked from commit 7eb332af5d6e4ed76030f84d68bb62eaca7fdac2)
---
 nixos/modules/misc/nixpkgs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 3a717fddaba2..f7f3f9a69d94 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -195,7 +195,6 @@ in
     system = mkOption {
       type = types.str;
       example = "i686-linux";
-      default = { system = builtins.currentSystem; };
       description = ''
         Specifies the Nix platform type on which NixOS should be built.
         It is better to specify <code>nixpkgs.localSystem</code> instead.
