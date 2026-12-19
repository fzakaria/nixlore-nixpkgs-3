From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/54] home-assistant-custom-lovelace-modules.custom-sidebar: 18.0.0 -> 18.1.0
Date: Sat, 19 Dec 2026 22:24:17 +0000
Message-ID: <604828.patch.ecc9a2dd6382@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/ecc9a2dd638256844349e3166f45504b486fcdac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222417.S5GztEOAtu1KLT5WeA1XRX_cy341JfRW3krpC7ePYsI@z>

Diff: https://github.com/elchininet/custom-sidebar/compare/v18.0.0...v18.1.0

Changelog: https://github.com/elchininet/custom-sidebar/releases/tag/v18.1.0
---
 .../custom-lovelace-modules/custom-sidebar/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
index cd7ebf24c2a6..4d300d4a76f4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
@@ -12,20 +12,20 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "custom-sidebar";
-  version = "18.0.0";
+  version = "18.1.0";
 
   src = fetchFromGitHub {
     owner = "elchininet";
     repo = "custom-sidebar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9x+rqvP1HQU4PlVJQmAw1Cn5RiQ+WYN6TIyQVUb88QY=";
+    hash = "sha256-G/p+8ye3ttIqp7WNGVybANAd4SmYQisLTSuoqWlxi18=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-IHUFjVorIf7wsmHY+CkJy7bvwgcBnG0I8o6VxSrTffU=";
+    hash = "sha256-YLmvxtLuHUmCUg3h/Gm8IQQ1uexTP8rPiroo373KaO8=";
   };
 
   nativeBuildInputs = [
