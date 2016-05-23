From: "NikolaMandic" <mn080202@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inflection: init at 0.3.1
Date: Mon, 23 May 2016 22:18:14 +0000
Message-ID: <15656.patch.6ea369f3ea90@nixpkgs.nixlore.dev>
In-Reply-To: <15656@nixpkgs.nixlore.dev>
References: <15656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15656/commits/6ea369f3ea90df390cb958331922eaec90710a2a
X-GitHub-Login: NikolaMandic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 706d0644b444..a37fc6d55e11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27475,4 +27475,25 @@ in modules // {
       maintainers = with maintainers; [ peterhoeg ];
     };
   };
+
+  inflection = buildPythonPackage rec {
+     version = "0.3.1";
+     name = "inflection-${version}";
+
+     src = pkgs.fetchurl {
+       url= "mirror://pypi/i/inflection/${name}.tar.gz";
+       sha256 = "1jhnxgnw8y3mbzjssixh6qkc7a3afc4fygajhqrqalnilyvpzshq";
+     };
+
+     propagatedBuildInputs = with self; [  ];
+
+     disabled = isPy3k;
+
+     meta = {
+       homepage = https://github.com/jpvanhal/inflection;
+       description = "A port of Ruby on Rails inflector to Python";
+       maintainers = with maintainers; [ NikolaMandic ];
+     };
+  };
+
 }
