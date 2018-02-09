From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos: make `boot.kernel.features` internal
Date: Fri, 09 Feb 2018 22:41:19 +0000
Message-ID: <34791.patch.c1e79039f0db@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791/commits/c1e79039f0db378e6b0e2946b187574b5fa76df4
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't useful as public API. It should be used by options to
activate kernel features for use with specific programs.
---
 nixos/modules/system/boot/kernel.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 5eba2165435a..d78f9d9389c6 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -24,9 +24,13 @@ in
     boot.kernel.features = mkOption {
       default = {};
       example = literalExample "{ debug = true; }";
+      internal = true;
       description = ''
         This option allows to enable or disable certain kernel features.
-        grep features pkgs/os-specific/linux/kernel/common-config.nix
+        It's not API, because it's about kernel feature sets, that
+        make sense for specific use cases. Mostly along with programs,
+        which would have separate nixos options.
+        `grep features pkgs/os-specific/linux/kernel/common-config.nix`
       '';
     };
 
