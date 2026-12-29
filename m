From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-oss: 2.28.3 -> 2.28.4
Date: Tue, 29 Dec 2026 19:02:03 +0000
Message-ID: <609064.patch.a10826828681@nixpkgs.nixlore.dev>
In-Reply-To: <609064@nixpkgs.nixlore.dev>
References: <609064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609064/commits/a10826828681def8ca5a59828be1c3245142eb88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drone/package.nix b/pkgs/by-name/dr/drone/package.nix
index e290afd9e8a7..b4deb075a91c 100644
--- a/pkgs/by-name/dr/drone/package.nix
+++ b/pkgs/by-name/dr/drone/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "drone.io${lib.optionalString (!enableUnfree) "-oss"}";
-  version = "2.28.3";
+  version = "2.28.4";
 
   src = fetchFromGitHub {
     owner = "harness";
     repo = "harness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PPYsVosLcyFpTrQXiEyEIjgPaR/3DVTswr21MiMJm0o=";
+    hash = "sha256-VZm1Xn5OSTLELscUW/+ClLYrW2ajHF9hFyBjDnkOXwY=";
   };
 
-  vendorHash = "sha256-BHfuQ4bloqvdqHK4HSlzHVd9r0yhGkWqLY0XZazwiZQ=";
+  vendorHash = "sha256-OscugHyC2SMtA4lZodmASheCpmwCToQh6GuNo0us9go=";
 
   tags = lib.optionals (!enableUnfree) [
     "oss"
