From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] meles: fix checkFlags
Date: Wed, 23 Dec 2026 17:56:28 +0000
Message-ID: <606561.patch.34875ed22a1d@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/34875ed22a1d13aaf266c97cf9a7cf4a985cce98
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meles/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meles/package.nix b/pkgs/by-name/me/meles/package.nix
index 95edc43a62e5..684618b53854 100644
--- a/pkgs/by-name/me/meles/package.nix
+++ b/pkgs/by-name/me/meles/package.nix
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = [ "version" ];
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-skip TestProxyVersionWithConfigHash|TestProxyVersionWithConfigHash/rules_and_config|TestVersioning|TestProxyVersionWithConfigHash/default_options"
+    "-skip=TestProxyVersionWithConfigHash|TestProxyVersionWithConfigHash/rules_and_config|TestVersioning|TestProxyVersionWithConfigHash/default_options"
   ];
 
   passthru.updateScript = nix-update-script { };
