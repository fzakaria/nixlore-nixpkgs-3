From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: use GitHub releases in updateScript
Date: Mon, 21 Dec 2026 13:56:32 +0000
Message-ID: <605553.patch.788c848d7e51@nixpkgs.nixlore.dev>
In-Reply-To: <605553@nixpkgs.nixlore.dev>
References: <605553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605553/commits/788c848d7e5137eebcef7b238a4e644628512fbf
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The releases.atom feed also lists the v2.10.4-gpg tag, which nix-update
ranks above 2.10.4, so nixpkgs-update proposed it as an update (#596443).
The releases API only returns actual releases.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cr/cracklib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index f9f7e602bf7b..82662707a82a 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
     tests = {
       cross =
         let
