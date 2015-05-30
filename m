From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grsecurity: remove kernelPackages option
Date: Sat, 30 May 2015 23:30:29 +0000
Message-ID: <8080.patch.873405a38582@nixpkgs.nixlore.dev>
In-Reply-To: <8080@nixpkgs.nixlore.dev>
References: <8080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8080/commits/873405a38582864237c8ca756fc0e0a5e54a3257
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grsecurity module should accept any boot.kernelPackages
that declares grsecurity support.
---
 nixos/modules/security/grsecurity.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index d7164aa6fbc1..605247f2e18b 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -20,15 +20,6 @@ in
         '';
       };
 
-      kernelPackages = mkOption {
-        type = types.package;
-        description = ''
-          The kernel package set to use. In order to
-          understand how to set this option appropriately, please see
-          the NixOS wiki: TODO FIXME.
-        '';
-      };
-
       /*
       stable = mkOption {
         type = types.bool;
