From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] Revert "nix: apply NixOS/nix#2422"
Date: Thu, 21 Feb 2019 16:07:08 +0000
Message-ID: <56157.patch.837b819979df@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/837b819979dfe40c0c9622c9cd406e60361e6399
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dfe725a5a7cf995527d7129d932b82aff64a85c1.
Didn't help.
---
 pkgs/tools/package-management/nix/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 9a624290b441..56b4e0d80af5 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -154,18 +154,10 @@ in rec {
       sha256 = "5d22dad058d5c800d65a115f919da22938c50dd6ba98c5e3a183172d149840a4";
     };
   }).overrideAttrs (super: {
-    patches = [
-      # fetchGit rev = "*"
-      (fetchpatch {
-        url = "https://github.com/NixOS/nix/commit/4b279a099f19bd13a98fa2ae519c4aa263bb6b6e.patch";
-        sha256 = "0sisavs3x2p37hrmhnhvhh2rzb0qyjvvd4y0azk25329wylqnw88";
-      })
-      # fetchGit global lock
-      (fetchpatch {
-        url = "https://github.com/NixOS/nix/commit/3e368bb085fb6057dfdcd13fa6a226a83c35e3a4.patch";
-        sha256 = "154xhd6sv6qx15mlq76vzz5f1mz2vfz0n9n759iiihd9p9awng6j";
-      })
-    ];
+   patches = [(fetchpatch {
+     url = "https://github.com/NixOS/nix/commit/4b279a099f19bd13a98fa2ae519c4aa263bb6b6e.patch";
+     sha256 = "0sisavs3x2p37hrmhnhvhh2rzb0qyjvvd4y0azk25329wylqnw88";
+   })];
   }) // { perl-bindings = perl-bindings {
     nix = nixStable;
     needsBoost = true;
