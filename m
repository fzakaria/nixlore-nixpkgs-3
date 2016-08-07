From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: Removes doCheck = false
Date: Sun, 07 Aug 2016 06:31:59 +0000
Message-ID: <17573.patch.1c816a3fd6f8@nixpkgs.nixlore.dev>
In-Reply-To: <17573@nixpkgs.nixlore.dev>
References: <17573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17573/commits/1c816a3fd6f829cb5945a57cf711c6f28b280670
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package builds fine without this line.
---
 pkgs/applications/misc/hello/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index bf63df4d154e..ab6c92f27908 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -8,8 +8,6 @@ stdenv.mkDerivation rec {
     sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
   };
 
-  doCheck = false;
-
   meta = {
     description = "A program that produces a familiar, friendly greeting";
     longDescription = ''
