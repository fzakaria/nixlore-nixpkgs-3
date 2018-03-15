From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] policycoreutils: build with gcc6
Date: Thu, 15 Mar 2018 21:43:40 +0000
Message-ID: <37148.patch.553de6f3d8f9@nixpkgs.nixlore.dev>
In-Reply-To: <37148@nixpkgs.nixlore.dev>
References: <37148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37148/commits/553de6f3d8f99da1b13bd9b536bafaf78f8b26d9
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this version (2.4) doesn't build w/gcc7
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77bb97eace3f..364732b7559f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13694,7 +13694,10 @@ with pkgs;
 
   pmtools = callPackage ../os-specific/linux/pmtools { };
 
-  policycoreutils = callPackage ../os-specific/linux/policycoreutils { };
+  policycoreutils = callPackage ../os-specific/linux/policycoreutils {
+    # v2.4 doesn't build with gcc7. remove this for v2.7
+    stdenv = overrideCC stdenv gcc6;
+  };
 
   powerdns = callPackage ../servers/dns/powerdns { };
 
