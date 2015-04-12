From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] stdenv: Add helper attributes for cross builds.
Date: Sun, 12 Apr 2015 06:45:30 +0000
Message-ID: <7334.patch.b607101f916a@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/b607101f916a84517ae252e3bbe655d539286bfe
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have quite a lot of the following:

stdenv ? cross && stdenv.cross.libc == "msvcrt"'

... and similar in nixpkgs, which is not only error-prone (oh, damn,
typo in "libSystem"), but also very repetitive.

The default values for the generic stdenv are set to false, so the we
can use these checks even outside of crossAttrs.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/stdenv/adapters.nix        | 5 +++++
 pkgs/stdenv/generic/default.nix | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 81231fdf97a1..2d94ea0f5f1e 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -115,6 +115,11 @@ rec {
     } // {
       inherit cross gccCross binutilsCross;
       ccCross = gccCross;
+
+      # Don't forget to set these to false in "pkgs/stdenv/generic/default.nix"!
+      isCrossWin    = cross.libc == "msvcrt";
+      isCrossDarwin = cross.libc == "libSystem";
+      isCross64     = stdenv.lib.hasPrefix "x86_64-" cross.config;
     };
 
 
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6960c84ba5e3..7d79e315562e 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -231,6 +231,13 @@ let
       # Whether we should run paxctl to pax-mark binaries.
       needsPax = isLinux;
 
+      # Attributes for cross-building, set to false by default and only
+      # become true if we're really cross-building.
+      # Look in pkgs/stdenv/adapters.nix -> makeStdenvCross for reference.
+      isCrossWin    = false;
+      isCrossDarwin = false;
+      isCross64     = false;
+
       inherit mkDerivation;
 
       # For convenience, bring in the library functions in lib/ so
