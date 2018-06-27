From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders: disallow sub in requireFile
Date: Wed, 27 Jun 2018 01:51:29 +0000
Message-ID: <42637.patch.f194659ddbac@nixpkgs.nixlore.dev>
In-Reply-To: <42637@nixpkgs.nixlore.dev>
References: <42637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42637/commits/f194659ddbac889755737e7e2dc09b0bb821396a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requireFile call was being substituted from the binary cache. We
do not want this to happen as the user needs to download the file
themselves.
---
 pkgs/build-support/trivial-builders.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index bce5436353c3..f9816b2d0d7c 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -181,6 +181,7 @@ rec {
       outputHashAlgo = hashAlgo;
       outputHash = hash;
       preferLocalBuild = true;
+      allowSubstitutes = false;
       builder = writeScript "restrict-message" ''
         source ${stdenvNoCC}/setup
         cat <<_EOF_
