From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] weston: use pixman_cairo.
Date: Wed, 13 Mar 2013 22:06:30 +0000
Message-ID: <378.patch.323d7e2ab58c@nixpkgs.nixlore.dev>
In-Reply-To: <378@nixpkgs.nixlore.dev>
References: <378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378/commits/323d7e2ab58c01fd88f0a53dbab4e0b535ae0b0f
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to use the same variant of pixman as cairo, otherwise compilation fails
with unresolved symbols.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 334c497cdec2..a9830b9f248c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8053,6 +8053,7 @@ let
     cairo = cairo.override {
       glSupport = true;
     };
+    pixman = pixman_cairo;
   };
 
   wings = callPackage ../applications/graphics/wings { };
