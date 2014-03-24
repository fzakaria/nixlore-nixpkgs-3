From: "vi" <noreply@example.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Patch *all* references to `sys.exec_prefix`.
Date: Mon, 24 Mar 2014 18:56:43 +0000
Message-ID: <2022.patch.5149f278aa61@nixpkgs.nixlore.dev>
In-Reply-To: <2022@nixpkgs.nixlore.dev>
References: <2022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2022/commits/5149f278aa61cb52fa65d39cc383c1c7d8e4360d
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mnemosyne/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index 3598cca04618..f55a7efe9643 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -16,7 +16,7 @@ in pythonPackages.buildPythonPackage rec {
   ];
   preConfigure = ''
     substituteInPlace setup.py --replace /usr $out
-    substituteInPlace setup.py --replace sys.exec_prefix \"$out\"
+    find . -type f -exec grep -H sys.exec_prefix {} ';' | cut -d: -f1 | xargs sed -i s,sys.exec_prefix,\"$out\",
   '';
   installCommand = "python setup.py install --prefix=$out";
   meta = {
