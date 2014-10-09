From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Removed kde4_next, because kde 4.14 will be the last kde4
Date: Thu, 09 Oct 2014 12:27:01 +0000
Message-ID: <4436.patch.205c550e5417@nixpkgs.nixlore.dev>
In-Reply-To: <4436@nixpkgs.nixlore.dev>
References: <4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4436/commits/205c550e5417d1dc706c410bfbae5f648d1d5a19
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b831a5c25a7..e2dc4267ef1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11238,8 +11238,6 @@ let
 
   kde4 = recurseIntoAttrs pkgs.kde414;
 
-  kde4_next = recurseIntoAttrs( lib.lowPrioSet pkgs.kde414 );
-
   kde414 = kdePackagesFor (pkgs.kde414 // {
       libusb = libusb1;
       libcanberra = libcanberra_kde;
