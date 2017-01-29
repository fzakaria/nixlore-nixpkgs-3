From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv meta checks: do them lazily
Date: Sun, 29 Jan 2017 20:22:39 +0000
Message-ID: <22277.patch.37e7b22cebc5@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277/commits/37e7b22cebc574039f44527be85a51f44f690ebb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow querying meta on disallowed derivations – broken, unfree, etc.
But keep checking of the conditions including dependencies when
instantiating a derviation.

Performance: this causes creating another copy of the attr-map.
`nix-env -f . -qa` shows a roughly 2% increase in time and space.
`nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix`
shows a higher increase (8-9%), but *real time* is not noticeably different,
probably due to GC being parallelized.
---
 pkgs/stdenv/generic/check-meta.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index cd20c4a3cefc..e47f00db8de3 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -1,6 +1,6 @@
 # Extend a derivation with checks for brokenness, license, etc.  Throw a
 # descriptive error when the check fails; return `derivationArg` otherwise.
-# Note: no dependencies are checked in this step.
+# See the bottom of this file for details.
 
 { lib, config, system, meta, derivationArg, mkDerivationArg }:
 
@@ -204,5 +204,13 @@ let
            else true;
 
 in
-  assert validityCondition;
-  derivationArg
+  # As a compromise, do the check when evaluating the name attribute;
+  #   the intention is to also catch any attempt to show in nix-env -qa,
+  #   while allowing to query meta (surprisingly even --no-name doesn't break that).
+  # Note that any attempts to access the derivation (or output paths, etc.)
+  #   will lead to evaluating names in the whole build-time closure,
+  #   triggering these checks.
+  derivationArg // {
+    name = assert validityCondition; derivationArg.name;
+  }
+
