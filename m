From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] androidStudioPackages: Use recurseIntoAttrs
Date: Wed, 01 Aug 2018 17:53:06 +0000
Message-ID: <44310.patch.8caeec1ba78d@nixpkgs.nixlore.dev>
In-Reply-To: <44310@nixpkgs.nixlore.dev>
References: <44310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44310/commits/8caeec1ba78df3c0dbf3e8a8e9b1127073654799
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it makes sense that the other channels show up in nix-env as well.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 940f6f60be47..39eb6a3bbb22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15168,7 +15168,8 @@ with pkgs;
 
   amsn = callPackage ../applications/networking/instant-messengers/amsn { };
 
-  androidStudioPackages = callPackage ../applications/editors/android-studio { };
+  androidStudioPackages = recurseIntoAttrs
+    (callPackage ../applications/editors/android-studio { });
   android-studio = androidStudioPackages.stable;
   android-studio-preview = androidStudioPackages.preview; # TODO: Drop old alias after 18.09
 
