From: "Brian McKenna" <brian@simpleenergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add an attribute for 32-bit apulse
Date: Mon, 19 Jan 2015 06:05:41 +0000
Message-ID: <5841.patch.937bb19ae08f@nixpkgs.nixlore.dev>
In-Reply-To: <5841@nixpkgs.nixlore.dev>
References: <5841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5841/commits/937bb19ae08fd1c7919b67b5b26a14edb0a65230
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for calling apulse on 32-bit applications, such as Skype.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72cab0fd1cb0..2595f66195f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -488,6 +488,8 @@ let
 
   apulse = callPackage ../misc/apulse { };
 
+  apulse32 = callPackage_i686 ../misc/apulse { };
+
   archivemount = callPackage ../tools/filesystems/archivemount { };
 
   arandr = callPackage ../tools/X11/arandr { };
