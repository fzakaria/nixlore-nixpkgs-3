From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@ruiec.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calligra: fix build
Date: Mon, 01 Apr 2019 23:15:33 +0000
Message-ID: <58719.patch.396dcdf89bed@nixpkgs.nixlore.dev>
In-Reply-To: <58719@nixpkgs.nixlore.dev>
References: <58719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58719/commits/396dcdf89bedca26acee1b97e31d41134b745f8a
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff3ab12e6884..60699fbdd415 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16606,6 +16606,7 @@ in
   calligra = libsForQt5.callPackage ../applications/office/calligra {
     inherit (kdeApplications) akonadi-calendar akonadi-contacts;
     openjpeg = openjpeg_1;
+    poppler = poppler_0_61;
   };
 
   perkeep = callPackage ../applications/misc/perkeep { };
