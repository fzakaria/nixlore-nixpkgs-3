From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-orgs: 0.205 -> 0.217
Date: Fri, 25 Dec 2026 20:51:20 +0000
Message-ID: <607384.patch.5b9a78f3c131@nixpkgs.nixlore.dev>
In-Reply-To: <607384@nixpkgs.nixlore.dev>
References: <607384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607384/commits/5b9a78f3c1317e0dc83885d1c991dc69e2ef2d1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index c087baeaa846..48bdf3349b10 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-orgs";
-  version = "0.205";
+  version = "0.217";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-orgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/JYoZG7YZUCLi+ZTyRC0dtWt4EtfbqO4gTup/vXZphA=";
+    hash = "sha256-ms/TjAszGrzngbHl6qKX3LoTWg31eW0mXPJ1O+nkYW8=";
   };
 
-  mvnHash = "sha256-tNEH593YoDR7ZY6DPOIFFzTeY/hCXEzluv3ejle8VRw=";
+  mvnHash = "sha256-DQpJU3qvllkZN7ixl/V/WgDfIfwbYS/HcOT8yhPrSsA=";
 
   # no .git present, so give buildnumber a fallback and skip the spotless check
   mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
