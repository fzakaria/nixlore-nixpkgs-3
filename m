From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: libsystemd-journal unjailbreak
Date: Sat, 05 Nov 2016 19:56:08 +0000
Message-ID: <20198.patch.77f6453fe85b@nixpkgs.nixlore.dev>
In-Reply-To: <20198@nixpkgs.nixlore.dev>
References: <20198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20198/commits/77f6453fe85b38b25c24091fcd86bee74f97f62d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upper bound got fixed
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 69c0d073bc0c..82073ff09897 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1058,8 +1058,6 @@ self: super: {
   dataenc = doJailbreak super.dataenc;
 
   libsystemd-journal = overrideCabal super.libsystemd-journal (old: {
-    # https://github.com/ocharles/libsystemd-journal/pull/17
-    jailbreak = true;
     librarySystemDepends = old.librarySystemDepends or [] ++ [ pkgs.systemd ];
   });
 
