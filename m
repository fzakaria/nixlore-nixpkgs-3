From: "lainiwa" <26632061+lainiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coroot: add update script
Date: Sat, 19 Dec 2026 07:58:52 +0000
Message-ID: <604565.patch.672d0b67694e@nixpkgs.nixlore.dev>
In-Reply-To: <604565@nixpkgs.nixlore.dev>
References: <604565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604565/commits/672d0b67694e303fbdc8d75465c0aba77bdb30aa
X-GitHub-Login: lainiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index e98af56e7b58..17a45dd0be26 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   nodejs,
   npmHooks,
+  nix-update-script,
   lz4,
 }:
 
@@ -46,6 +47,8 @@ buildGoModule (finalAttrs: {
   # required for tests
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open-source APM & Observability tool";
     homepage = "https://coroot.com";
