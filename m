From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] guile-lint: use substituteInPlace instead of sed for prePatch
Date: Wed, 27 Sep 2017 13:53:42 +0000
Message-ID: <29850.patch.89238b8628a9@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/89238b8628a94b78e0f046c856008b17af020b34
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 07eb47799601..543e30cca7b8 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -16,9 +16,8 @@ in stdenv.mkDerivation {
   unpackPhase = ''tar xjvf "$src" && sourceRoot="$PWD/${name}"'';
 
   prePatch = ''
-    cat guile-lint.in |						\
-    sed 's|^exec guile|exec $\{GUILE:-${guile}/bin/guile}|g' > ,,tmp &&	\
-    mv ,,tmp guile-lint.in
+    substituteInPlace guile-lint.in --replace \
+      "exec guile" "exec ${guile}/bin/guile"
   '';
 
   doCheck = true;
