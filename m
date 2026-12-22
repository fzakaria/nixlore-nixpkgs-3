From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetring: add a version-regex to the update script
Date: Tue, 22 Dec 2026 07:41:14 +0000
Message-ID: <605896.patch.6cf17031514b@nixpkgs.nixlore.dev>
In-Reply-To: <605896@nixpkgs.nixlore.dev>
References: <605896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605896/commits/6cf17031514bb2674c0e674d2e443960ca2c52d6
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetring/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
index ebc77c893c40..a6ca413c411c 100644
--- a/pkgs/by-name/je/jetring/package.nix
+++ b/pkgs/by-name/je/jetring/package.nix
@@ -47,7 +47,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^debian/([0-9.]+)$" ];
+  };
 
   meta = {
     description = "Maintenance of gpg keyrings using changesets";
