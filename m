From: "Luca Favatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] androidenv: manually (!) delete oldest revision of google images
Date: Mon, 09 Mar 2020 03:52:08 +0000
Message-ID: <82118.patch.72e3836bfbd1@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118/commits/72e3836bfbd17d284a103e0c9b8269cda7f77d0d
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as same name hence clashing.

This shall rather be solved by enhancement of the scripts.
---
 .../generated/system-images-google_apis.nix          | 12 +-----------
 .../system-images-google_apis_playstore.nix          | 12 +-----------
 2 files changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
index 302d0b9063c9..a31b78b702e0 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
@@ -321,16 +321,6 @@
       sha1 = "ab009fc1308ded01539af4f8233b252d411145bc";
     };
   };
-  "28".google_apis."x86" = {
-    name = "system-image-28-google_apis-x86";
-    path = "system-images/android-28/google_apis/x86";
-    revision = "28-google_apis-x86";
-    displayName = "Google APIs Intel x86 Atom System Image";
-    archives.all = fetchurl {
-      url = https://dl.google.com/android/repository/sys-img/google_apis/x86-28_r09.zip;
-      sha1 = "7c84ba5cbc009132ce38df52830c17b9bffc54bb";
-    };
-  };
   "28".google_apis."x86" = {
     name = "system-image-28-google_apis-x86";
     path = "system-images/android-28/google_apis/x86";
@@ -391,4 +381,4 @@
       sha1 = "ae12e1c3e1b36043a299359850e9315f47262f81";
     };
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
index 6c4a654423d5..c64b1eeeff87 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
@@ -41,16 +41,6 @@
       sha1 = "eb5a944ceb691ca0648d0a6f0d93893a47223b5d";
     };
   };
-  "28".google_apis_playstore."x86" = {
-    name = "system-image-28-google_apis_playstore-x86";
-    path = "system-images/android-28/google_apis_playstore/x86";
-    revision = "28-google_apis_playstore-x86";
-    displayName = "Google Play Intel x86 Atom System Image";
-    archives.all = fetchurl {
-      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-28_r08.zip;
-      sha1 = "5381f9d52a3bf1967c9c92a25b20012cd68764c8";
-    };
-  };
   "28".google_apis_playstore."x86" = {
     name = "system-image-28-google_apis_playstore-x86";
     path = "system-images/android-28/google_apis_playstore/x86";
@@ -159,4 +149,4 @@
       sha1 = "aef2a953f20ca40ab94a4e1d633d2c84a27dc1e1";
     };
   };
-}
\ No newline at end of file
+}
