From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: 0-unstable-2026-10-22 -> 0-unstable-2026-12-03
Date: Sat, 19 Dec 2026 23:02:23 +0000
Message-ID: <604841.patch.b361235f38ea@nixpkgs.nixlore.dev>
In-Reply-To: <604841@nixpkgs.nixlore.dev>
References: <604841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604841/commits/b361235f38eadd22d168c7e66bb81e88bbc8463f
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 0b1846cd82af..786647a29577 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -41,18 +41,18 @@ let
   steelix-unwrapped = helix-unwrapped.overrideAttrs (
     finalAttrs: _: {
       pname = "steelix-unwrapped";
-      version = "0-unstable-2026-10-22";
+      version = "0-unstable-2026-12-03";
 
       src = fetchFromGitHub {
         owner = "mattwparas";
         repo = "helix";
-        rev = "424add100eac9ca258d969b985a8ac370469ec05";
-        hash = "sha256-wBjRHntxoxT+fo85i0rct/NWN/OG/Z6nVky/Efb2gjE=";
+        rev = "6be323a8a3f018a13a7809bd922bb21bc0dcb297";
+        hash = "sha256-Jz6ZjvRdWVAKNXx7UI7tnXUGNpnupezXeZkz9Q+Q51c=";
       };
 
       cargoDeps = rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) src pname version;
-        hash = "sha256-h4HkOppmseHzX1gHUGO1XSwrg4uCJ4PjmI/3WsYp2C4=";
+        hash = "sha256-eumrKsgmRaq/UdTt/xSAyuEwkPP71Z8Brtn9PfS27oA=";
       };
 
       cargoBuildFlags = [
