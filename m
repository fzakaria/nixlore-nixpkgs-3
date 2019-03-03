From: "ft" <git@f-t.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyqt4: fix nativeBuildInputs
Date: Sun, 03 Mar 2019 07:18:24 +0000
Message-ID: <56769.patch.e577737671ec@nixpkgs.nixlore.dev>
In-Reply-To: <56769@nixpkgs.nixlore.dev>
References: <56769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56769/commits/e577737671ec8350076b9f2b4ad4b3b9d911cbfe
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/4.x.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/4.x.nix b/pkgs/development/python-modules/pyqt/4.x.nix
index a747d42e418a..4b51678f0dc6 100644
--- a/pkgs/development/python-modules/pyqt/4.x.nix
+++ b/pkgs/development/python-modules/pyqt/4.x.nix
@@ -16,6 +16,12 @@ in buildPythonPackage {
     sha256 = "1nw8r88a5g2d550yvklawlvns8gd5slw53yy688kxnsa65aln79w";
   };
 
+  nativeBuildInputs = [ pkgconfig lndir qt4 ];
+
+  buildInputs = [ makeWrapper dbus ];
+
+  propagatedBuildInputs = [ sip ];
+
   configurePhase = ''
     mkdir -p $out
     lndir ${dbus-python} $out
@@ -41,11 +47,6 @@ in buildPythonPackage {
     ${python.executable} configure.py $configureFlags "''${configureFlagsArray[@]}"
   '';
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ makeWrapper qt4 lndir dbus ];
-
-  propagatedBuildInputs = [ sip ];
-
   postInstall = ''
     for i in $out/bin/*; do
       wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
