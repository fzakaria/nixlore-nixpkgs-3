From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wineUnstable: 5.5 -> 5.6
Date: Tue, 28 Apr 2020 18:46:56 +0000
Message-ID: <86243.patch.6beec3441fec@nixpkgs.nixlore.dev>
In-Reply-To: <86243@nixpkgs.nixlore.dev>
References: <86243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86243/commits/6beec3441fecccb20ae8be2c7d11a78fa782e356
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update staging as well
---
 pkgs/misc/emulators/wine/sources.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 0e3eb2ce6986..b217d15d1bc4 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -39,19 +39,20 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the SHA256 for staging as well.
-    version = "5.5";
+    version = "5.6";
     url = "https://dl.winehq.org/wine/source/5.x/wine-${version}.tar.xz";
-    sha256 = "1z7mvl6fgk7cg8vmy157r8azcz89srnckbzvsc6cva7a1fdi7qx0";
+    sha256 = "1rh0pk8mbi3bb0di13swzxn7nwnrbfsfizdv472vv3ymf5z8l6ah";
     inherit (stable) mono gecko32 gecko64;
   };
 
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "0wcj73xcxsk5897m5fg14cjir2md167m09jjjv9z9n6157bfr9fw";
+    sha256 = "0hgcz9g5r66jdwxqvzfk5cclmxn9r2biabmz448480fvrkxzafz1";
     owner = "wine-staging";
     repo = "wine-staging";
-    rev = "v${version}";
+    # rev = "v${version}";
+    rev = "v5.6.1"; # FIXME: replace with "normal line" above when 5.7 out
   };
 
   winetricks = fetchFromGitHub rec {
