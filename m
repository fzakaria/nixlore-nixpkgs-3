From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-xdebug: add expression
Date: Thu, 27 Jun 2013 02:35:00 +0000
Message-ID: <682.patch.72afda56d591@nixpkgs.nixlore.dev>
In-Reply-To: <682@nixpkgs.nixlore.dev>
References: <682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/682/commits/72afda56d5913672ff2189a4e04c50a0f9201546
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index da06eaec35cd..68e968d571e9 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -166,5 +166,19 @@ in
       cp -R syntax "$out/vim-plugins"
     '';
   };
+
+  xdebug = stdenv.mkDerivation {
+    name = "vim-xdebug-a4980fa65f7f159780593ee37c178281691ba2c4";
+
+    src = fetchurl {
+      url = "https://github.com/joonty/vim-xdebug/archive/a4980fa65f7f159780593ee37c178281691ba2c4.tar.gz";
+      sha256 = "1348gzp0zhc2wifvs5vmf92m9y8ik8ldnvy7bawsxahy8hmhiksk";
+    };
+
+    installPhase = ''
+      mkdir -p "$out/vim-plugins"
+      cp -R plugin "$out/vim-plugins"
+    '';
+  };
 }
 
