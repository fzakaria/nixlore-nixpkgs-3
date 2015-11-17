From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/39] release-python.nix: drop darwin and i686-linux, add py35
Date: Tue, 17 Nov 2015 10:53:32 +0000
Message-ID: <11086.patch.2ebaf14eba37@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086/commits/2ebaf14eba37a21c1e9dc4d112e5ab49cd55f44f
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 029ea7c9d4c6..1c654272bb8e 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -6,7 +6,7 @@
 { nixpkgs ? { outPath = (import ./all-packages.nix {}).lib.cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
 , officialRelease ? false
 , # The platforms for which we build Nixpkgs.
-  supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
+  supportedSystems ? [ "x86_64-linux" ]
 }:
 
 with import ./release-lib.nix {inherit supportedSystems; };
@@ -14,6 +14,7 @@ with import ./release-lib.nix {inherit supportedSystems; };
 (mapTestOn {
   pypyPackages = packagePlatforms pkgs.pypyPackages;
   pythonPackages = packagePlatforms pkgs.pythonPackages;
-  python34Packages = packagePlatforms pkgs.python34Packages;
   python33Packages = packagePlatforms pkgs.python33Packages;
+  python34Packages = packagePlatforms pkgs.python34Packages;
+  python35Packages = packagePlatforms pkgs.python35Packages;
 })
