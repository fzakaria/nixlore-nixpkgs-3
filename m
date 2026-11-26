From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wootility: 5.4.2 -> 5.4.3
Date: Thu, 26 Nov 2026 23:43:58 +0000
Message-ID: <593907.patch.6e26ee79280f@nixpkgs.nixlore.dev>
In-Reply-To: <593907@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907/commits/6e26ee79280fde3bd3b407156724c5f1999b2e30
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://wooting.io/wootility/changelogs/5.4.3
* use sha512- over sha256- to keep consistent with upstream hashes used
  in updateScript
---
 pkgs/by-name/wo/wootility/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 3d574d6702c3..3e356c3f2c80 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -8,17 +8,17 @@
 }:
 let
   pname = "wootility";
-  version = "5.4.2";
+  version = "5.4.3";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://wooting.io/_backend/public/wootility/download?os=linux&version=${version}";
-      hash = "sha512-3n73cnXW81w+7ta6+nnPymEriU9CpfKwX8DFNuxuNMMEBCyL6YgpQmxa0qKY6hr9WiiHQyuqvrSe+bXURwv31w==";
+      hash = "sha512-lUdZPhAqk8OrwJRvYNoD0hIOuxg9a6hdVYu3CMLqEA0GmlScj6TLwDsIebcJgIQ1Ez42PfD8B9oE+2dCqnRuRg==";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://wooting.io/_backend/public/wootility/download?os=mac&platform=arm64&version=${version}";
-      hash = "sha256-TU6QtBaZkJAPf7nWrtFurRB6rrpyvtFqaKN9PB94kS4=";
+      hash = "sha512-6k3BOeKC+qDSa3wHbjEdyofYPEBWNUoNAQDScEOHto7jNPJmx+ToddekCmv5/W7BkkekqrImKUqBXz4Cfy8zBg==";
     };
   };
 
