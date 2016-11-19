From: "Phil Scott" <me@philscotted.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.pipes-binary: dontCheck
Date: Sat, 19 Nov 2016 11:38:48 +0000
Message-ID: <20545.patch.3adc6516f862@nixpkgs.nixlore.dev>
In-Reply-To: <20545@nixpkgs.nixlore.dev>
References: <20545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20545/commits/3adc6516f862d6fed3d47688dcc5aaf7c19fc1f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests depend on binary <0.8
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 661af0dd261b..f9f57698a4a6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -436,6 +436,7 @@ self: super: {
   optional = dontCheck super.optional;
   os-release = dontCheck super.os-release;
   persistent-redis = dontCheck super.persistent-redis;
+  pipes-binary = dontCheck super.pipes-binary;
   pipes-extra = dontCheck super.pipes-extra;
   pipes-websockets = dontCheck super.pipes-websockets;
   postgresql-binary = dontCheck super.postgresql-binary; # needs a running postgresql server
