From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/47] payme: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:47 +0000
Message-ID: <606552.patch.3a7fd4203161@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/3a7fd42031613bf53b354bf4b5604583544f4917
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payme/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
index b830954b82e9..be3bb6a9bb70 100644
--- a/pkgs/by-name/pa/payme/package.nix
+++ b/pkgs/by-name/pa/payme/package.nix
@@ -31,10 +31,12 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X 'main.buildTime=$(cat BUILD_TIME)'"
+    ldflags+=("-X main.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X 'main.buildTime=$(cat BUILD_TIME)'")
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "QR code generator (ASCII & PNG) for SEPA payments";
     mainProgram = "payme";
