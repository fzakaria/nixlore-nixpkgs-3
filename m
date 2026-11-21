From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] skills: 1.10.1 -> 1.11.0
Date: Sat, 21 Nov 2026 12:31:25 +0000
Message-ID: <591265.patch.9583cdb4361c@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/9583cdb4361cb5107e9c6a4a50e3c7eda3c221b6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skills/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skills/package.nix b/pkgs/by-name/sk/skills/package.nix
index 42f7b586e521..36b534969880 100644
--- a/pkgs/by-name/sk/skills/package.nix
+++ b/pkgs/by-name/sk/skills/package.nix
@@ -14,20 +14,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "skills";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OE85DVorVd1lBySKZRdpucMp06Y913iPmAyAVjVXe5Y=";
+    hash = "sha256-47CkmTmZz4y48XY4RCTQylELMxalOEHh9jiK1UDfI70=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     fetcherVersion = 3;
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    hash = "sha256-I8d+gUM6rNIzEXwdXzjGx6/LiZmTxPjJGNtcI9EVYB0=";
+    hash = "sha256-iCg3rsW6SYgbcAF+bu8pHak/gj8HRJkkpQtnntbNHxQ=";
   };
 
   nativeBuildInputs = [
