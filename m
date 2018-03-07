From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon.nix: fix requireSignedBinaryCaches with Nix 1.11
Date: Wed, 07 Mar 2018 03:32:54 +0000
Message-ID: <36402.patch.7716c0938e82@nixpkgs.nixlore.dev>
In-Reply-To: <36402@nixpkgs.nixlore.dev>
References: <36402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36402/commits/7716c0938e8250e025071def1be75532481476f0
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that in Nix 1.11, if the signed-binary-caches option is set
to an empty string, it will still require a signed binary cache.
---
 nixos/modules/services/misc/nix-daemon.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 72b70b28c80f..fc5a19db361a 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -52,8 +52,8 @@ let
         auto-optimise-store = ${boolToString cfg.autoOptimiseStore}
         ${if isNix20 then ''
           require-sigs = ${if cfg.requireSignedBinaryCaches then "true" else "false"}
-        '' else ''
-          signed-binary-caches = ${if cfg.requireSignedBinaryCaches then "*" else ""}
+        '' else optionalString cfg.requireSignedBinaryCaches ''
+          signed-binary-caches = *
         ''}
         trusted-users = ${toString cfg.trustedUsers}
         allowed-users = ${toString cfg.allowedUsers}
