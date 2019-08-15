From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/hardened: use graphene-hardened malloc by default"
Date: Thu, 15 Aug 2019 16:51:38 +0000
Message-ID: <66687.patch.4ead3d2ec3d4@nixpkgs.nixlore.dev>
In-Reply-To: <66687@nixpkgs.nixlore.dev>
References: <66687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66687/commits/4ead3d2ec3d4fac9ee22da47bbe3bc9defb62c49
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 48ff4f119735dc60c3e2794a71b00757b838d877.

Causes too much breakage to be enabled by default [1][2].

[1]: https://github.com/NixOS/nixpkgs/issues/61489
[2]: https://github.com/NixOS/nixpkgs/issues/65000
---
 nixos/modules/profiles/hardened.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 3ff9a2b4fde0..b748a7c296df 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -14,8 +14,6 @@ with lib;
 
   nix.allowedUsers = mkDefault [ "@users" ];
 
-  environment.memoryAllocator.provider = mkDefault "graphene-hardened";
-
   security.hideProcessInformation = mkDefault true;
 
   security.lockKernelModules = mkDefault true;
