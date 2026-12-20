From: "Fedi Jamoussi" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] readest: keep only en-US.pak for CEF
Date: Sun, 20 Dec 2026 01:29:12 +0000
Message-ID: <604890.patch.b87057fa9d3a@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/b87057fa9d3a27c04f3fe01ab1a12704655dacbc
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220012912.QnN7bFoyKAvJtEVww5dDgpm65c32Nv_B528lPTiJgIw@z>

https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375275808
---
 pkgs/by-name/re/readest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 3d9289da6b69..867bb9b51ace 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -187,6 +187,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         find $out -mindepth 1 -delete
         strip ./Release/*.so*
         mv ./Release/* $out/
+
+        find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
         mv ./Resources/* $out/
         mv ./include $out/
 
