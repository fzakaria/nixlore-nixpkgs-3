From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fribidi: add patch for CVE-2019-18397
Date: Mon, 18 Nov 2019 20:18:58 +0000
Message-ID: <73707.patch.48f0a534d8fc@nixpkgs.nixlore.dev>
In-Reply-To: <73707@nixpkgs.nixlore.dev>
References: <73707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73707/commits/48f0a534d8fccf9b943b015ebe2c52625d4d7c2b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(adjusted cherry-pick from 55b583d334005cc0e51226f7b73f33ee2aed3938)
---
 pkgs/development/libraries/fribidi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
index 9798347eaddf..f0c1f92262cf 100644
--- a/pkgs/development/libraries/fribidi/default.nix
+++ b/pkgs/development/libraries/fribidi/default.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/fribidi/fribidi/pull/88.patch";
       sha256 = "1n4l6333vhbxfckwg101flmvq6bbygg66fjp69ddcjqaqb6gh9k9";
     })
+    (fetchpatch {
+      name = "CVE-2019-18397.patch";
+      url = "https://github.com/fribidi/fribidi/commit/034c6e9a1d296286305f4cfd1e0072b879f52568.patch";
+      sha256 = "102xrbf1l5gvavkxd6csx8pj3rlgcw10c0y4h4d40yhn84b1p0y8";
+    })
   ];
 
   postPatch = ''
