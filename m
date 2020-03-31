From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] documentation.nixos.enable: Default to false
Date: Tue, 31 Mar 2020 12:20:37 +0000
Message-ID: <83871.patch.c4944d6e5148@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871/commits/c4944d6e51483b319962360ae1ed5579f81706ca
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generation of configuration.nix is hugely expensive. For example,
evaluation of the configuration of my laptop takes 3.97s realtime with
documentation.nixos.enable set to 'true', but 2.42s with it set to
'false'. In other words, documentation generation accounts for 39% of
evaluation time.

Given that the docs are readily available online (and in a more
convenient form than 'man configuration.nix'), it seems better to
disable them by default.
---
 nixos/modules/misc/documentation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 7ad4be9a02e6..024926e32b73 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -139,7 +139,7 @@ in
 
       nixos.enable = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           Whether to install NixOS's own documentation.
           <itemizedlist>
