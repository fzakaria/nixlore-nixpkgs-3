From: "Richard Wallace" <rwallace@thewallacepack.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] disable tests on http-media
Date: Sat, 17 Jan 2015 23:50:23 +0000
Message-ID: <5818.patch.7abfc12a9ab9@nixpkgs.nixlore.dev>
In-Reply-To: <5818@nixpkgs.nixlore.dev>
References: <5818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5818/commits/7abfc12a9ab9c8d83d2938baa995c062fff480d5
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4746060bfda1..66921545b2d2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -132,6 +132,8 @@ self: super: {
   # https://github.com/haskell/bytestring/issues/41
   bytestring_0_10_4_1 = dontCheck super.bytestring_0_10_4_1;
 
+  # https://github.com/zmthy/http-media/issues/6
+  http-media = dontCheck super.http-media;
 }
 // {
   # Not on Hackage yet.
