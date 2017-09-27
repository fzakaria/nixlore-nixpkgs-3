From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] guile-lint: patchPhase -> prePatch
Date: Wed, 27 Sep 2017 13:53:41 +0000
Message-ID: <29850.patch.ea4adc5f5fa0@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/ea4adc5f5fa083b108591b425acf81f32c5fe1a2
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 68173083c1dc..07eb47799601 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -15,7 +15,7 @@ in stdenv.mkDerivation {
 
   unpackPhase = ''tar xjvf "$src" && sourceRoot="$PWD/${name}"'';
 
-  patchPhase = ''
+  prePatch = ''
     cat guile-lint.in |						\
     sed 's|^exec guile|exec $\{GUILE:-${guile}/bin/guile}|g' > ,,tmp &&	\
     mv ,,tmp guile-lint.in
