From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upass: init at 0.1.2
Date: Mon, 07 Sep 2015 09:31:11 +0000
Message-ID: <9690.patch.21fa99342eb1@nixpkgs.nixlore.dev>
In-Reply-To: <9690@nixpkgs.nixlore.dev>
References: <9690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9690/commits/21fa99342eb1deb69d014122ede9d26e53171341
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd41889ea499..28940d135088 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14601,7 +14601,28 @@ let
     };
   };
 
+  upass = buildPythonPackage rec {
+    version = "0.1.2";
+    name = "upass-${version}";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/u/upass/upass-${version}.tar.gz";
+      sha256 = "1navsygidw77kr8ap8wlfwvjn3gf0chrq896yv8s4nfmaqpm39zc";
+    };
+
+    propagatedBuildInputs = with pythonPackages; [
+      pyperclip
+      urwid
+    ];
+
+    doCheck = false;
 
+    meta = {
+      description = "Console UI for pass";
+      homepage = https://github.com/Kwpolska/upass;
+      license = licenses.bsd3;
+    };
+  };
 
   update_checker = pythonPackages.buildPythonPackage rec {
     name = "update_checker-0.11";
