From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.tls-async: make compatible with x509 1.2.1
Date: Tue, 08 Dec 2026 14:09:40 +0000
Message-ID: <599306.patch.b63ee1d2a7a5@nixpkgs.nixlore.dev>
In-Reply-To: <599306@nixpkgs.nixlore.dev>
References: <599306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599306/commits/b63ee1d2a7a58ff8a6506cd236f5f271d8444b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/async.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/ocaml-modules/tls/async.nix b/pkgs/development/ocaml-modules/tls/async.nix
index d70f6b4b6498..aa2b2ee27180 100644
--- a/pkgs/development/ocaml-modules/tls/async.nix
+++ b/pkgs/development/ocaml-modules/tls/async.nix
@@ -1,5 +1,6 @@
 {
   buildDunePackage,
+  fetchpatch,
   tls,
   async,
   cstruct-async,
@@ -12,6 +13,14 @@ buildDunePackage {
 
   inherit (tls) src version;
 
+  patches = [
+    # Compatibility with x509 ≥ 1.2.1
+    (fetchpatch {
+      url = "https://github.com/mirleft/ocaml-tls/commit/caafc4b973f7e06b41c2d3b743f6e4f3b6426898.patch";
+      hash = "sha256-U/1rAfZB5Rf99d4H+3QNufbN1AjEpx8jZwQdesuRY/o=";
+    })
+  ];
+
   minimalOCamlVersion = "4.14";
 
   doCheck = true;
