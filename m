From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wineUnstable: 5.6 -> 5.7
Date: Tue, 28 Apr 2020 18:46:57 +0000
Message-ID: <86243.patch.c73ceca1e422@nixpkgs.nixlore.dev>
In-Reply-To: <86243@nixpkgs.nixlore.dev>
References: <86243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86243/commits/c73ceca1e422082efafccdbc899441b94a5d4924
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging updated as well
---
 pkgs/misc/emulators/wine/sources.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index b217d15d1bc4..1933634239ee 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -39,20 +39,19 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the SHA256 for staging as well.
-    version = "5.6";
+    version = "5.7";
     url = "https://dl.winehq.org/wine/source/5.x/wine-${version}.tar.xz";
-    sha256 = "1rh0pk8mbi3bb0di13swzxn7nwnrbfsfizdv472vv3ymf5z8l6ah";
+    sha256 = "04j7kf52iz6hkwja1nqfflgxmc8d82pcpcy6qby7avxmdnf9pj8n";
     inherit (stable) mono gecko32 gecko64;
   };
 
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "0hgcz9g5r66jdwxqvzfk5cclmxn9r2biabmz448480fvrkxzafz1";
+    sha256 = "1ipa01nkraclvcprfp8fpskvrxcg8ml870r7lamhkf37ban2fzpz";
     owner = "wine-staging";
     repo = "wine-staging";
-    # rev = "v${version}";
-    rev = "v5.6.1"; # FIXME: replace with "normal line" above when 5.7 out
+    rev = "v${version}";
   };
 
   winetricks = fetchFromGitHub rec {
