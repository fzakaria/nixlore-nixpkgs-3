From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glimpse: patch segfault
Date: Mon, 02 Mar 2020 22:35:10 +0000
Message-ID: <81563.patch.5c581ac9888a@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563/commits/5c581ac9888a42c6213cbff7849a470f9872420f
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/glimpse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
index 8b3573d78830..8f96ce358e8f 100644
--- a/pkgs/applications/graphics/glimpse/default.nix
+++ b/pkgs/applications/graphics/glimpse/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchpatch
 , fetchurl
 , substituteAll
 , pkgconfig
@@ -133,6 +134,12 @@ in stdenv.mkDerivation rec {
       src = ./remove-cc-reference.patch;
       cc_version = stdenv.cc.cc.name;
     })
+
+    (fetchpatch {
+      name = "segfault_in_gimp_param_spec_layer_id.patch";
+      url = "https://github.com/glimpse-editor/Glimpse/commit/2dcb60016eb52659932fc71ff2e635986c06ebc0.patch";
+      sha256 = "00j17fqvf9iw6wkmb6kk5kb5v6wpsy1pg7r7nlk7prylv4kh08a1";
+    })
   ];
 
   postFixup = ''
