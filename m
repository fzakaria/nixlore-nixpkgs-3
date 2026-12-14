From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cte: fix build with flit-core 4
Date: Mon, 14 Dec 2026 16:32:37 +0000
Message-ID: <602386.patch.c108eb6dc65d@nixpkgs.nixlore.dev>
In-Reply-To: <602386@nixpkgs.nixlore.dev>
References: <602386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602386/commits/c108eb6dc65d3ac005d2cdfb31031dc00b88ef8a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cte/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-cte/default.nix b/pkgs/development/python-modules/django-cte/default.nix
index d02b95fe402c..fe10cc2dc02e 100644
--- a/pkgs/development/python-modules/django-cte/default.nix
+++ b/pkgs/development/python-modules/django-cte/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-pXTnk3Z+6jiqq7Q2JTpHxZSNHaTRT3lAAeuHTQIuzBM=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.2,<4' 'flit_core'
+  '';
+
   build-system = [
     flit-core
   ];
