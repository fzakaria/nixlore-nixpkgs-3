From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [26.11] dawarich: add patch for CVE-2026-158232
Date: Wed, 23 Dec 2026 16:05:25 +0000
Message-ID: <606533.patch.da1d4f9fe63b@nixpkgs.nixlore.dev>
In-Reply-To: <606533@nixpkgs.nixlore.dev>
References: <606533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606533/commits/da1d4f9fe63bfa9a33a95a4bf1442abf221a2b0d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master has newer version
---
 pkgs/by-name/da/dawarich/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 74d341e3b51b..f1cc6df3918b 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -7,6 +7,7 @@
   defaultGemConfig,
   fetchFromGitHub,
   fetchNpmDeps,
+  fetchpatch2,
   nixosTests,
   nodejs,
   npmHooks,
@@ -47,6 +48,16 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix for CVE-2026-158232
+    # https://nvd.nist.gov/vuln/detail/cve-2026-158232
+    (fetchpatch2 {
+      name = "CVE-2026-158232.patch";
+      url = "https://github.com/Freika/dawarich/commit/d9896716e324518521aa333246e6fd7df07b9c8a.patch?full_index=1";
+      hash = "sha256-2e3AHOBYTnFnJpd2uNHunp9sAodiibkBVg9LsWPcaCQ=";
+    })
+  ];
+
   postPatch = ''
     # move import directory to a more convenient place, otherwise its behind systemd private tmp
     substituteInPlace ./app/services/imports/watcher.rb \
