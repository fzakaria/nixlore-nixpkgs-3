From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] icingaweb2: use strictDeps, structuredAttrs, and finalAttrs
Date: Mon, 13 Jul 2026 21:36:35 +0000
Message-ID: <541605.patch.699aed405a6a@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/699aed405a6a9210ca0c117692f7e411e4c091f5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/icingaweb2/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index b40c416cb8a3..7f099e7f8928 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -7,17 +7,20 @@
   nixosTests,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "icingaweb2";
   version = "2.12.6";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icingaweb2";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-iKxvrZcwzUoh+TVsmx8jVjwHeklT1+dqzhY4kBbOB8Q=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
@@ -42,4 +45,4 @@ stdenvNoCC.mkDerivation rec {
     mainProgram = "icingacli";
     platforms = lib.platforms.all;
   };
-}
+})
