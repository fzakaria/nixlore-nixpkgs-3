From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] beancount-pygments-lexer: init at 0.1.1
Date: Sat, 28 May 2016 16:36:31 +0000
Message-ID: <15785.patch.f1eddfee8698@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/f1eddfee8698fd9093a2be79de3c050bdfef0087
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8281e0a5b799..c4b1fd2f7b41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1891,6 +1891,24 @@ in modules // {
     };
   };
 
+  beancount-pygments-lexer = buildPythonPackage (rec {
+    version = "0.1.2";
+    name = "beancount-pygments-lexer-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/b/beancount-pygments-lexer/${name}.tar.gz";
+      sha256 = "0qil39ckf6jhlgjwlxjrfphmx5zs9zhp0b92mrw99kbi06f1qcdq";
+    };
+
+    buildInputs = with self; [ pygments ];
+
+    meta = {
+      homepage = https://github.com/aumayr/beancount-pygments-lexer/;
+      license = licenses.mit;
+      description = "pygments-Lexer for beancount-files";
+    };
+  });
+
   beautifulsoup = buildPythonPackage (rec {
     name = "beautifulsoup-3.2.1";
     disabled = isPy3k;
