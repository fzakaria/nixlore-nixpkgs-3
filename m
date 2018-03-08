From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add name to maintainers' list
Date: Thu, 08 Mar 2018 14:04:29 +0000
Message-ID: <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
In-Reply-To: <36526@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526/commits/46f9e1063618679e8370d22ffe236f59ae99cb65
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 5 +++++
 pkgs/development/libraries/sundials/default.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4aee16313aa4..d08eea3fdff5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1548,6 +1548,11 @@
     github = "iblech";
     name = "Ingo Blechschmidt";
   };
+  idontgetoutmuch = {
+    email = "dominic@steinitz.org";
+    github = "idontgetoutmuch";
+    name = "Dominic Steinitz";
+  };
   igsha = {
     email = "igor.sharonov@gmail.com";
     github = "igsha";
diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
index f06618e37881..41f7267fdca9 100644
--- a/pkgs/development/libraries/sundials/default.nix
+++ b/pkgs/development/libraries/sundials/default.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
     description = "Suite of nonlinear differential/algebraic equation solvers";
     homepage    = https://computation.llnl.gov/casc/sundials/main.html;
     platforms   = platforms.all;
-    maintainers = [ idontgetoutmuch ];
-    licencse    = { url = https://computation.llnl.gov/projects/sundials/license; };
+    maintainers = [ maintainers.idontgetoutmuch ];
+    license     = licenses.bsd3;
   };
 
 }
