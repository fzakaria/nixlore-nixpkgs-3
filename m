From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress: DFHack not launching automatically, loading to black screen
Date: Fri, 21 Aug 2020 06:36:41 +0000
Message-ID: <56013.c678070081@nixpkgs.nixlore.dev>
In-Reply-To: <56013@nixpkgs.nixlore.dev>
References: <56013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56013#issuecomment-678070081
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hjones2199 This is because twbt *is* out of date -- mifki has not update their repo since 2019. However, there is a fork by thurin (found here: https://github.com/thurin/df-twbt/), which appears up-to-date. Applying the following diff, I get `Warning: Plugin twbt compiled for DFHack 0.47.04-alpha0-84-g24ceff8f, running DFHack 0.47.04-alpha0-unknown` (but it still works, because everything looks better):

```diff
diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
index b5bff0e9b7a..eb8033e295a 100644
--- a/pkgs/games/dwarf-fortress/twbt/default.nix
+++ b/pkgs/games/dwarf-fortress/twbt/default.nix
@@ -42,8 +42,8 @@ let
       prerelease = false;
     };
     "0.47.04" = {
-      twbtRelease = "6.61";
-      sha256 = "07bqy9rkd64h033sxdpigp5zq4xrr0xd36wdr1b21g649mv8j6yw";
+      twbtRelease = "6.xx";
+      sha256 = "sha256-DWuSUSq7UpjBh3KapOVd2NcdCOEksuiY/2oGwF2xh2k=";
       prerelease = false;
     };
   };
@@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation rec {
   version = release.twbtRelease;
 
   src = fetchurl {
-    url = "https://github.com/mifki/df-twbt/releases/download/v${version}/twbt-${version}-linux.zip";
+    url = "https://github.com/thurin/df-twbt/releases/download/0.47.04-alpha0-200322005/twbt-6.xx-linux64-200322005.zip";
     sha256 = release.sha256;
   };
```

Do note that I hardcoded the url, so it might not work for anything but version 0.47.04-alpha0 of dfhack.
