From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/47] pingu: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:48 +0000
Message-ID: <606552.patch.ba5250e8d215@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/ba5250e8d215d45c62fa4963430aaa25f1702cf6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingu/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pingu/package.nix b/pkgs/by-name/pi/pingu/package.nix
index 46411cd3ad82..80365d45a877 100644
--- a/pkgs/by-name/pi/pingu/package.nix
+++ b/pkgs/by-name/pi/pingu/package.nix
@@ -29,9 +29,11 @@ buildGoModule (finalAttrs: {
     "-X main.appVersion=${finalAttrs.version}"
   ];
   preBuild = ''
-    ldflags+=" -X main.appRevision=$(cat ldflags_revision)"
+    ldflags+=("-X main.appRevision=$(cat ldflags_revision)")
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Ping command implementation in Go but with colorful output and pingu ascii art";
     homepage = "https://github.com/CactiChameleon9/pingu/";
