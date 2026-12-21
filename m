From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] pomerium: 0.34.2 -> 0.34.4
Date: Mon, 21 Dec 2026 21:35:09 +0000
Message-ID: <605724.patch.39f1d3c6480b@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/39f1d3c6480bca5167758f1dfb2529280605d34d
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomerium/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index bffeff59571c..9979d4b3f2d2 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -20,12 +20,12 @@ let
 
   pomerium-envoy = callPackage ./pomerium-envoy.nix { };
 
-  version = "0.34.2";
+  version = "0.34.4";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-CYeP8pxJSQLsiweurdug953G/BMtrP5IDdVDT/+f4LA=";
+    hash = "sha256-CtIR08m0Oae3E5laTEaDpUSH0ySedqy2ESfCtPiLHE4=";
   };
   vendorHash = "sha256-dBDsHFV+G32aAoj8pNPyC/AHu+teFmmkB+MaBOwTmDQ=";
 
@@ -50,6 +50,11 @@ buildGo127Module (finalAttrs: {
     overrideModAttrs
     ;
 
+  postPatch = ''
+    # Unpin from specific minor versions
+    sed -Ei 's,^go ([0-9]+.[0-9]+)(.[0-9]+)?$,go \1,' go.work go.mod
+  '';
+
   nativeBuildInputs = [ jq ];
 
   ui = buildNpmPackage {
