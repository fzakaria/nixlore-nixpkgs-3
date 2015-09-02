From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-web.py: disable Py3k interpreter
Date: Wed, 02 Sep 2015 20:59:45 +0000
Message-ID: <9619.patch.fbe7056d2bfd@nixpkgs.nixlore.dev>
In-Reply-To: <9619@nixpkgs.nixlore.dev>
References: <9619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9619/commits/fbe7056d2bfd56228d1119eb0f4f46a7a11e50fd
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d16d98d23741..7f4c311d4bce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14828,6 +14828,7 @@ let
   web = buildPythonPackage rec {
     version = "0.37";
     name = "web.py-${version}";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/w/web.py/web.py-${version}.tar.gz";
