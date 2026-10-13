From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: remove unused libgcrypt dependency
Date: Tue, 13 Oct 2026 18:35:05 +0000
Message-ID: <573710.patch.1c7a6f1d40d8@nixpkgs.nixlore.dev>
In-Reply-To: <573710@nixpkgs.nixlore.dev>
References: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710/commits/1c7a6f1d40d8ff6cfe1238850216c16f064e841b
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013183505.SQhXxDUw7-l_Xi84Uav-EX5kbtfACkCYSP5pHKzVq-M@z>

The libgcrypt library is nolonger used in chromium. This upstream issue confirms that it is not used anymore: https://issues.chromium.org/issues/40090583.
CUPS also doesn't use libgcrypt anymore: https://github.com/OpenPrinting/cups/commit/0728c89bcf3d3f32f588aaa645eac3cfbc7e02e2
---
 .../networking/browsers/chromium/common.nix           | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index f4312e715e2c..eb14bacaf473 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -102,7 +102,6 @@
   ungoogled ? false,
   ungoogled-chromium,
   # Optional dependencies:
-  libgcrypt ? null, # cupsSupport
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
 }:
@@ -564,10 +563,7 @@ let
       libevdev
     ]
     ++ lib.optional systemdSupport systemdLibs
-    ++ lib.optionals cupsSupport [
-      libgcrypt
-      cups
-    ]
+    ++ lib.optional cupsSupport cups
     ++ [
       libpulseaudio
     ];
@@ -626,10 +622,7 @@ let
       libevdev
     ]
     ++ lib.optional systemdSupport systemdLibs
-    ++ lib.optionals cupsSupport [
-      libgcrypt
-      cups
-    ]
+    ++ lib.optional cupsSupport cups
     ++ [
       libpulseaudio
     ];
