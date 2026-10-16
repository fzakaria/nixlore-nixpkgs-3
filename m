From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bulwark-plugins: merge permissions and optionalPermissions
Date: Fri, 16 Oct 2026 17:47:15 +0000
Message-ID: <574920.patch.c9b56043c46c@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/c9b56043c46c24b70c0eb2f5a0ca579873d2622a
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174715.QjoItEiYRDGN9eQnPrdELBiMtTmvrxK4MNJnOL8iTxM@z>

---
 pkgs/by-name/bu/bulwark/plugins.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..b1ae891a9c3e 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -31,6 +31,12 @@ let
 
         strictDeps = true;
 
+        configurePhase = ''
+          # Merge optionalPermissions with permissions
+          ${jq}/bin/jq -c '.permissions=.permissions + .optionalPermissions | del(.optionalPermissions)' manifest.json > merged.json
+          mv merged.json manifest.json
+        '';
+
         installPhase = ''
           runHook preInstall
 
