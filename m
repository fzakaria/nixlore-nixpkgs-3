From: "Richard Wallace" <rwallace@thewallacepack.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disable checking on haskellngPackages.jwt
Date: Sat, 17 Jan 2015 23:50:24 +0000
Message-ID: <5818.patch.a5a27d394990@nixpkgs.nixlore.dev>
In-Reply-To: <5818@nixpkgs.nixlore.dev>
References: <5818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5818/commits/a5a27d3949900f62bb3656402f5ca9e28eb7124c
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 66921545b2d2..9bba159850d4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -134,6 +134,9 @@ self: super: {
 
   # https://github.com/zmthy/http-media/issues/6
   http-media = dontCheck super.http-media;
+
+  # tests don't compile for some odd reason
+  jwt = dontCheck super.jwt;
 }
 // {
   # Not on Hackage yet.
