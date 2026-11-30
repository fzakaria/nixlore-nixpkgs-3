From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ruby.withPackages: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 16:58:58 +0000
Message-ID: <595670.patch.a726dc71065b@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/a726dc71065bdd2ea94f4fa5685420ca91827c60
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/with-packages/default.nix b/pkgs/development/ruby-modules/with-packages/default.nix
index 5f3d87aefb71..fe5efcd245b7 100644
--- a/pkgs/development/ruby-modules/with-packages/default.nix
+++ b/pkgs/development/ruby-modules/with-packages/default.nix
@@ -64,6 +64,8 @@ let
       wrappedRuby = stdenv.mkDerivation {
         name = "wrapped-${ruby.name}";
         nativeBuildInputs = [ makeBinaryWrapper ];
+        strictDeps = true;
+        __structuredAttrs = true;
         buildCommand = ''
           mkdir -p $out/bin
           for i in ${ruby}/bin/*; do
@@ -81,6 +83,9 @@ let
       ]
       ++ selected;
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       dontUnpack = true;
 
       installPhase = ''
