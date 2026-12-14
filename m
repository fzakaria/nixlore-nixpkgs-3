From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-orgs: 0.202 -> 0.205
Date: Mon, 14 Dec 2026 06:03:49 +0000
Message-ID: <602197.patch.d3221074aadf@nixpkgs.nixlore.dev>
In-Reply-To: <602197@nixpkgs.nixlore.dev>
References: <602197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602197/commits/d3221074aadf9ce294ba45895f2fa3a194bffdf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index ba547669933e..c087baeaa846 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-orgs";
-  version = "0.202";
+  version = "0.205";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-orgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rVHvz636bYM6S+cXgQ6fl89n3ktUL3Z+94DtXzMxUjc=";
+    hash = "sha256-/JYoZG7YZUCLi+ZTyRC0dtWt4EtfbqO4gTup/vXZphA=";
   };
 
-  mvnHash = "sha256-ad56Me5xkJ8PoHIiifp1S0/2e3rxpkXO5M8WitTkYZo=";
+  mvnHash = "sha256-tNEH593YoDR7ZY6DPOIFFzTeY/hCXEzluv3ejle8VRw=";
 
   # no .git present, so give buildnumber a fallback and skip the spotless check
   mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
