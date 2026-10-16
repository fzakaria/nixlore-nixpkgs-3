From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bulwark-plugins: merge permissions and optionalPermissions
Date: Fri, 16 Oct 2026 17:47:15 +0000
Message-ID: <574920.patch.7d2c6bcbd034@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/7d2c6bcbd0347fa1d267cf4902d7a97b50396a34
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174715.DtH2iE2y0S1q_cVS64ne8sOJ04OYqBn-o0EqXzbJCL0@z>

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
 
