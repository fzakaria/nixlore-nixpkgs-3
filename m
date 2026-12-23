From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/47] corerad: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:30 +0000
Message-ID: <606552.patch.d3470b700432@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/d3470b70043255460817f25fd3e55172c82540bc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corerad/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corerad/package.nix b/pkgs/by-name/co/corerad/package.nix
index 17a42e58deee..bbbdd93bdb54 100644
--- a/pkgs/by-name/co/corerad/package.nix
+++ b/pkgs/by-name/co/corerad/package.nix
@@ -23,8 +23,8 @@ buildGoModule (finalAttrs: {
   # we fetch the expected tag's timestamp from a file in the root of the
   # repository.
   preBuild = ''
-    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkVersion=v${finalAttrs.version}"
-    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkTimestamp=$(<.gittagtime)"
+    ldflags+=("-X github.com/mdlayher/corerad/internal/build.linkVersion=v${finalAttrs.version}")
+    ldflags+=("-X github.com/mdlayher/corerad/internal/build.linkTimestamp=$(<.gittagtime)")
   '';
 
   passthru = {
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/mdlayher/corerad";
     description = "Extensible and observable IPv6 NDP RA daemon";
