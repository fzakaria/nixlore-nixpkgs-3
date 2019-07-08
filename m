From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix polybarFull
Date: Mon, 08 Jul 2019 12:11:21 +0000
Message-ID: <64441.patch.34c3c11fb5c2@nixpkgs.nixlore.dev>
In-Reply-To: <64441@nixpkgs.nixlore.dev>
References: <64441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64441/commits/34c3c11fb5c272a45593b7212f0de631278c1361
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this build cannot support both wirelesstools and libnl at the same time,
and also cannot support both i3 and i3gaps.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5465bb02a9b7..6eb097e2c0bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19320,10 +19320,10 @@ in
     githubSupport = true;
     mpdSupport = true;
     pulseSupport  = true;
-    iwSupport = true;
+    iwSupport = false;
     nlSupport = true;
     i3Support = true;
-    i3GapsSupport = true;
+    i3GapsSupport = false;
   };
 
   ptex = callPackage ../development/libraries/ptex {};
