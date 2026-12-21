From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] deck: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:28:26 +0000
Message-ID: <605535.patch.a6552ad6acfb@nixpkgs.nixlore.dev>
In-Reply-To: <605535@nixpkgs.nixlore.dev>
References: <605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605535/commits/a6552ad6acfb1a60c4301fc99fc765a4aa85fe07
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/de/deck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index d07c43376197..9dc4d4bbd0a1 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true; # darwin/linux hash mismatch
   vendorHash = "sha256-s+Myezmm1nvnmxX8cz4Uv5IAK3TVN+L+Yi9EF6bsps0=";
+  __structuredAttrs = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
