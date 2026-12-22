From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: enable structuredAttrs
Date: Tue, 22 Dec 2026 11:03:14 +0000
Message-ID: <605951.patch.dfa7a8819b18@nixpkgs.nixlore.dev>
In-Reply-To: <605951@nixpkgs.nixlore.dev>
References: <605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605951/commits/dfa7a8819b185a8adfbb656df1d11bf0a895805b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 3e94178e94c8..602e3b923709 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -24,6 +24,8 @@ let
     pname = "${pname}-frontend";
     inherit version src;
 
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       yarnConfigHook
       yarnBuildHook
@@ -35,7 +37,7 @@ let
       hash = "sha256-ZhkCkaX6mzavOAfSyK81s6wVN59VvBkRVBfgIfw17vE=";
     };
 
-    NODE_ENV = "production";
+    env.NODE_ENV = "production";
     yarnBuildScript = "webpack";
 
     installPhase = ''
@@ -54,6 +56,8 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
+  __structuredAttrs = true;
+
   vendorHash = "sha256-PdJ6oCLC5CNLAXCS5KSrCTxUNcSxYLrx4myZ1e1TR58=";
 
   subPackages = [
