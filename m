From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: backport fix for legacy fetch cargo
Date: Thu, 13 Feb 2020 04:25:55 +0000
Message-ID: <79981.patch.faa46f42d974@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981/commits/faa46f42d974aec16a6c4605d7b895bf234066f7
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from PR #80153

(cherry picked from commit 4f8921bd7fa3744a8c2b9cfa475fb102e53d0230)
---
 pkgs/build-support/rust/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index ac0a8d3ae464..8db5e8afcc90 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -45,11 +45,17 @@ let
   # and have vendored deps, check them against the src attr for consistency.
   validateCargoDeps = cargoSha256 != "unset" && !legacyCargoFetcher;
 
+  # Some cargo builds include build hooks that modify their own vendor
+  # dependencies. This copies the vendor directory into the build tree and makes
+  # it writable. If we're using a tarball, the unpackFile hook already handles
+  # this for us automatically.
   setupVendorDir = if cargoVendorDir == null
-    then ''
+    then (''
       unpackFile "$cargoDeps"
       cargoDepsCopy=$(stripHash $cargoDeps)
-    ''
+    '' + stdenv.lib.optionalString legacyCargoFetcher ''
+      chmod -R +w "$cargoDepsCopy"
+    '')
     else ''
       cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
     '';
