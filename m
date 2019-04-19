From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.moviepy: Add deps for new version
Date: Fri, 19 Apr 2019 01:36:53 +0000
Message-ID: <59862.patch.951c5b86e9f2@nixpkgs.nixlore.dev>
In-Reply-To: <59862@nixpkgs.nixlore.dev>
References: <59862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59862/commits/951c5b86e9f23930b0ea0fff8fbdc89c8453e862
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #59857
---
 pkgs/development/python-modules/moviepy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 693d5cf5d7f0..6e75b8ddaea7 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -4,7 +4,10 @@
 , numpy
 , decorator
 , imageio
+, imageio-ffmpeg
 , isPy3k
+, proglog
+, requests
 , tqdm
 }:
 
@@ -19,7 +22,7 @@ buildPythonPackage rec {
 
   # No tests
   doCheck = false;
-  propagatedBuildInputs = [ numpy decorator imageio tqdm ];
+  propagatedBuildInputs = [ numpy decorator imageio imageio-ffmpeg tqdm requests proglog ];
 
   meta = with stdenv.lib; {
     description = "Video editing with Python";
