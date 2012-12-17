From: "Patrick John Wheeler" <Patrick.John.Wheeler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Turn on Python plugin for vim_configurable by default
Date: Mon, 17 Dec 2012 21:03:28 +0000
Message-ID: <218.patch.b264abcabb20@nixpkgs.nixlore.dev>
In-Reply-To: <218@nixpkgs.nixlore.dev>
References: <218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218/commits/b264abcabb205cdc63bb2afa9ca0b0771c6899c1
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python plugin for vim is turned on by default in ubuntu and other flavors of linux and mimicking
this in NixOS will help contribut to the impression that NixOS "just works."
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9e11d240f3c..f40dae08d0b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7907,7 +7907,7 @@ let
     inherit (pkgs) python perl tcl ruby /*x11*/;
     lua = pkgs.lua5;
     # optional features by flags
-    flags = [ "X11" ]; # only flag "X11" by now
+    flags = [ "python" "X11" ]; # only flag "X11" by now
   };
 
   virtviewer = callPackage ../applications/virtualization/virt-viewer {};
