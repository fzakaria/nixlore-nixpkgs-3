From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shaarli-material: 0.8.2 -> 0.8.3
Date: Mon, 06 Feb 2017 12:09:08 +0000
Message-ID: <22492.patch.1ea0514a2dce@nixpkgs.nixlore.dev>
In-Reply-To: <22492@nixpkgs.nixlore.dev>
References: <22492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22492/commits/1ea0514a2dce5f9cb34e5390205968103a83fa02
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/shaarli/material-theme.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/web-apps/shaarli/material-theme.nix b/pkgs/servers/web-apps/shaarli/material-theme.nix
index 59d16ac0e0fc..369fecda47aa 100644
--- a/pkgs/servers/web-apps/shaarli/material-theme.nix
+++ b/pkgs/servers/web-apps/shaarli/material-theme.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "shaarli-material-${version}";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "kalvn";
     repo = "Shaarli-Material";
     rev = "v${version}";
-    sha256 = "1gam080iwr8vd6k6liv0zmpb3zyw37a53nj1s4ywb4d2i68hjncd";
+    sha256 = "0ivq35183r5vyzvf47sgxwdxllmvhd5w9w75xgyp3kbw2na4yrmr";
   };
 
   patchPhase = ''
@@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
         --replace '.min.js"'  '.min.js#"' \
         --replace '.png"'     '.png#"'
     done
-
-    substituteInPlace material/loginform.html \
-        --replace '"ban_canLogin()"' '"ban_canLogin($conf)"' # PHP 7.1 fix (https://github.com/shaarli/Shaarli/issues/711)
   '';
 
   installPhase = ''
