From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] userborn-import-legacy: add updateScript
Date: Sun, 27 Dec 2026 09:17:03 +0000
Message-ID: <607971.patch.bb636051c5d9@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/bb636051c5d92a4be4eadfab0202c33a554ccf39
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091703.wKJCyTchg_QdbkrJ4duobHeLV447-tb0BpVWw8zOWw8@z>

---
 pkgs/by-name/us/userborn-import-legacy/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/userborn-import-legacy/package.nix b/pkgs/by-name/us/userborn-import-legacy/package.nix
index 6586b9ef5214..62e787b7bbda 100644
--- a/pkgs/by-name/us/userborn-import-legacy/package.nix
+++ b/pkgs/by-name/us/userborn-import-legacy/package.nix
@@ -2,18 +2,24 @@
   lib,
   rustPlatform,
   nixosTests,
+  inTreeCargoUpdater,
 }:
 
 rustPlatform.buildRustPackage {
   __structuredAttrs = true;
 
   pname = "userborn-import-legacy";
-  version = (lib.importTOML ./Cargo.toml).package.version;
+  version = "0.1.0";
 
   src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
 
   cargoLock.lockFile = ./Cargo.lock;
 
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./.;
+    packageFile = ./package.nix;
+  };
+
   passthru.tests = { inherit (nixosTests) userborn-migration; };
 
   meta = {
