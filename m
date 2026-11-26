From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] dart-source: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 14:41:19 +0000
Message-ID: <593662.patch.811be29879be@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/811be29879be8ad33a5f0a5b325435cc42502d8d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144119.y-l4FwHRRwfmdkUw4PyoJSZCkb_vMvm22VxF4_8D3x0@z>

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index fe1cbb1acd83..d5381d48abc7 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -62,6 +62,8 @@ let
       writableTmpDirAsHomeHook
     ];
 
+    strictDeps = true;
+
     env = {
       NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
       GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
@@ -117,6 +119,8 @@ let
       find . -name "*.pyc" -delete
       cp --recursive sdk $out
     '';
+
+    __structuredAttrs = true;
   });
 in
 dart-bin.overrideAttrs (oldAttrs: {
