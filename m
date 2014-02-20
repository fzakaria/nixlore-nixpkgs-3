From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] midoriWrapper: Use wrapBrowser instead of wrapFirefox
Date: Thu, 20 Feb 2014 14:46:42 +0000
Message-ID: <1798.patch.eab3542760dc@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/eab3542760dce8b3f4c99a1a94bf266110f74f17
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0acc0bf8b8c..64909b20ce01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8475,7 +8475,7 @@ let
 
   midori = callPackage ../applications/networking/browsers/midori { };
 
-  midoriWrapper = wrapFirefox
+  midoriWrapper = wrapBrowser
     { browser = midori; browserName = "midori"; desktopName = "Midori";
       icon = "${midori}/share/icons/hicolor/22x22/apps/midori.png";
     };
