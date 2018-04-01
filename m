From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Dwarf Fortress: Provide package with plugins
Date: Sun, 01 Apr 2018 23:09:25 +0000
Message-ID: <38313.patch.78c0c2169115@nixpkgs.nixlore.dev>
In-Reply-To: <38313@nixpkgs.nixlore.dev>
References: <38313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38313/commits/78c0c2169115ddd1271e549b7e4ac1d8506d8482
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package calls the existing wrapper enabling all available plugins:

* DFHack
* SoundSense
* StoneSense

Fixes #38307
---
 pkgs/games/dwarf-fortress/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index c759c4c60dae..6d8f8dd8a82b 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -22,6 +22,16 @@ let
       };
     };
 
+    hacked = callPackage ./wrapper {
+      enableDFHack = true;
+      enableSoundSense = true;
+      enableStoneSense = true;
+      themes = {
+        "phoebus" = phoebus-theme;
+        "cla" = cla-theme;
+      };
+    };
+
     dwarf-therapist-original = pkgs.qt5.callPackage ./dwarf-therapist {
       texlive = pkgs.texlive.combine {
         inherit (pkgs.texlive) scheme-basic float caption wrapfig adjmulticol sidecap preprint enumitem;
