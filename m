From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix: Completely remove temporary package definition.
Date: Thu, 09 Oct 2014 08:43:21 +0000
Message-ID: <4432.patch.61cd168db07b@nixpkgs.nixlore.dev>
In-Reply-To: <4432@nixpkgs.nixlore.dev>
References: <4432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4432/commits/61cd168db07b9621d0140abfe6a890681425a014
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9b0f28eb6a1..316ae7afef0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -572,8 +572,6 @@ let
 
   grc = callPackage ../tools/misc/grc { };
 
-  nixuser = callPackage ../tools/package-management/nixuser { };
-
   otool = callPackage ../os-specific/darwin/otool { };
 
   pass = callPackage ../tools/security/pass {
