From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: respect the `name` argument
Date: Thu, 22 Oct 2015 14:50:11 +0000
Message-ID: <10539.patch.b31e78d41d3a@nixpkgs.nixlore.dev>
In-Reply-To: <10539@nixpkgs.nixlore.dev>
References: <10539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10539/commits/b31e78d41d3a5740648a6b95c9b4fa06bedbd6ee
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this `fetchzip` breaks if `url` doesn’t end with `zip`,
even if proper `name` was given.
---
 pkgs/build-support/fetchzip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 46e7d917160c..187fe6503574 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -28,7 +28,7 @@ lib.overrideDerivation (fetchurl ({
       mkdir "$unpackDir"
       cd "$unpackDir"
 
-      renamed="$TMPDIR/${baseNameOf url}"
+      renamed="$TMPDIR/${baseNameOf name}"
       mv "$downloadedFile" "$renamed"
       unpackFile "$renamed"
 
