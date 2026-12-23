From: "Fedi Jamoussi" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] readest: keep only en-US.pak for CEF
Date: Wed, 23 Dec 2026 21:32:04 +0000
Message-ID: <606650.patch.c02d46b8e737@nixpkgs.nixlore.dev>
In-Reply-To: <606650@nixpkgs.nixlore.dev>
References: <606650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606650/commits/c02d46b8e737004e7c8af10ab31cef0d065e6649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375275808

(cherry picked from commit b87057fa9d3a27c04f3fe01ab1a12704655dacbc)
---
 pkgs/by-name/re/readest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index d77eb387218c..9459588dc997 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -194,6 +194,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         find $out -mindepth 1 -delete
         strip ./Release/*.so*
         mv ./Release/* $out/
+
+        find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
         mv ./Resources/* $out/
         mv ./include $out/
 
