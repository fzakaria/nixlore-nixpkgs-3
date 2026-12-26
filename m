From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vue-language-server: fix broken post install
Date: Sat, 26 Dec 2026 00:31:40 +0000
Message-ID: <607459.patch.ceb426c0810a@nixpkgs.nixlore.dev>
In-Reply-To: <607459@nixpkgs.nixlore.dev>
References: <607459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607459/commits/ceb426c0810a0cbca5095e3c6a9b7864cc40be41
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix for http://redirect.github.com/pnpm/pnpm/issues/8307 no longer required
---
 pkgs/by-name/vu/vue-language-server/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 143cb35389ab..037e8451578a 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -50,11 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preInstall = ''
-    # the mv commands are workaround for https://github.com/pnpm/pnpm/issues/8307
-    mv packages packages.dontpruneme
     CI=true pnpm prune --prod
-    find packages.dontpruneme/**/node_modules -xtype l -delete
-    mv packages.dontpruneme packages
 
     find -type f \( -name "*.ts" ! -name "*.d.ts" -o -name "*.map" \) -exec rm -rf {} +
 
