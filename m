From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Use Nix default version of boost library.
Date: Tue, 23 Sep 2014 09:49:29 +0000
Message-ID: <4226.patch.48265fd1816b@nixpkgs.nixlore.dev>
In-Reply-To: <4226@nixpkgs.nixlore.dev>
References: <4226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4226/commits/48265fd1816ba5bb44221c5261bbbe90538c4c74
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdc444ec30bf..1e26b713caca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10077,8 +10077,7 @@ let
 
   smartdeblur = callPackage ../applications/graphics/smartdeblur { };
 
-  # TODO: boost is just fixed as boost156 is split into out and lib, and I don't know how to access lib
-  snapper = callPackage ../tools/misc/snapper { boost=boost149; };
+  snapper = callPackage ../tools/misc/snapper { };
 
   snd = callPackage ../applications/audio/snd { };
 
