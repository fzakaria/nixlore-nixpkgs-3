From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonefl: uses python.interpreter
Date: Mon, 27 Aug 2018 10:07:53 +0000
Message-ID: <45668.patch.4637166ead62@nixpkgs.nixlore.dev>
In-Reply-To: <45668@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668/commits/4637166ead62c5a0e1c98173a055b53231c5c3bc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-efl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
index b1696a11f77b..8e3e9d9a5845 100644
--- a/pkgs/development/python-modules/python-efl/default.nix
+++ b/pkgs/development/python-modules/python-efl/default.nix
@@ -21,9 +21,9 @@ buildPythonPackage rec {
     export NIX_CFLAGS_COMPILE="$(pkg-config --cflags efl) -I${python.pkgs.dbus-python}/include/dbus-1.0 $NIX_CFLAGS_COMPILE"
   '';
   
-  preBuild = "${python}/bin/${python.executable} setup.py build_ext";
+  preBuild = "${python.interpreter} setup.py build_ext";
 
-  installPhase= "${python}/bin/${python.executable} setup.py install --prefix=$out";
+  installPhase= "${python.interpreter} setup.py install --prefix=$out";
 
   doCheck = false;
 
