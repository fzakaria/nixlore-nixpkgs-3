From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] imagemagick: enable strictDeps
Date: Wed, 16 Dec 2026 14:05:24 +0000
Message-ID: <603207.patch.973515e601f7@nixpkgs.nixlore.dev>
In-Reply-To: <603207@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207/commits/973515e601f743656fdef95c1f55fea220e708cb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagick/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 9a605a129f6b..81ddec4b4f6a 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -167,6 +167,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libwebpSupport libwebp
   ++ lib.optional fftwSupport fftw;
 
+  strictDeps = true;
+
   postInstall = ''
     (cd "$dev/include" && ln -s ImageMagick* ImageMagick)
     # Q16HDRI = 16 bit quantum depth with HDRI support, and is the default ImageMagick configuration
