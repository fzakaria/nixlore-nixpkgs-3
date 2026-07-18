From: "SomeDev" <oleg.szew@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wordhunter: 1.1.0 -> 1.1.6
Date: Sat, 18 Jul 2026 15:01:51 +0000
Message-ID: <543250.patch.1881ca1f56e3@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250/commits/1881ca1f56e3c4a4023908c01c8396daf3098bd0
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718150151.CLk540mg2keHnjZPqmorYqIQfmKAKM58AjCkS13pE5o@z>

Update to the latest upstream release, as requested in review.

Verified against the 1.1.6 AppImage that the pieces this package
rewrites are unchanged since 1.1.0: the desktop entry still has
Exec=word-hunter-rustified, the AppStream metainfo still lists
<binary>word-hunter-rustified</binary> with launchable
com.wordhunter.app.desktop, and icons are still shipped under
usr/share/icons.
---
 pkgs/by-name/wo/wordhunter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wordhunter/package.nix b/pkgs/by-name/wo/wordhunter/package.nix
index a055dfdfbf55..b1a5228e693b 100644
--- a/pkgs/by-name/wo/wordhunter/package.nix
+++ b/pkgs/by-name/wo/wordhunter/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "wordhunter";
-  version = "1.1.0";
+  version = "1.1.6";
 
   src = fetchurl {
     url = "https://github.com/Ironship/WordHunter/releases/download/WordHunter${version}/WordHunter-${version}-x86_64.AppImage";
-    hash = "sha256-e+dduzoxYahFHKitLcEWGSHA7XkagQj0iGl4HuLKMCI=";
+    hash = "sha256-0Izr6UA/PiovVAAQhNwJ4jXuUHecFwMqPGL++6bqK+M=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
