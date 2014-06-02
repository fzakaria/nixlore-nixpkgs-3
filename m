From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "s3cmd-1.5-pre-81e3842f7a: Use buildInputs, not propagatedBuildInputs."
Date: Mon, 02 Jun 2014 08:10:01 +0000
Message-ID: <2809.patch.d7182bdf2bcd@nixpkgs.nixlore.dev>
In-Reply-To: <2809@nixpkgs.nixlore.dev>
References: <2809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2809/commits/d7182bdf2bcd9d1863506d7d532dcd844764bc80
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 01211ff333a8554a45fbf3147a6ac4e550523a59.
---
 pkgs/tools/networking/s3cmd/git.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/s3cmd/git.nix b/pkgs/tools/networking/s3cmd/git.nix
index a7d43a470f81..6193137c8d41 100644
--- a/pkgs/tools/networking/s3cmd/git.nix
+++ b/pkgs/tools/networking/s3cmd/git.nix
@@ -9,7 +9,7 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "13jqw19ws5my8r856j1p7xydwpyp8agnzxkjv6pa7h72wl7rz90i";
   };
 
-  buildInputs = with pythonPackages; [ dateutil ];
+  propagatedBuildInputs = with pythonPackages; [ dateutil ];
 
   meta = with stdenv.lib;  {
     description = "Command line tool for managing Amazon S3 and CloudFront services";
