From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scitools: Add BSD license and maintainer
Date: Wed, 06 Sep 2017 20:06:11 +0000
Message-ID: <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
In-Reply-To: <29059@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059/commits/36cf99b6a8bbdac760ce938e64d34b47d8726477
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                  | 1 +
 pkgs/development/python-modules/scitools/default.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ea1cff03fe2e..e6e9222ce5fe 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -258,6 +258,7 @@
   j-keck = "Jürgen Keck <jhyphenkeck@gmail.com>";
   jagajaga = "Arseniy Seroka <ars.seroka@gmail.com>";
   jammerful = "jammerful <jammerful@gmail.com>";
+  jamtrott = "James D. Trotter <james.trotter@gmail.com>";
   jansol = "Jan Solanti <jan.solanti@paivola.fi>";
   javaguirre = "Javier Aguirre <contacto@javaguirre.net>";
   jb55 = "William Casarin <jb55@jb55.com>";
diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
index c48a0c12d0dc..9127c520fee3 100644
--- a/pkgs/development/python-modules/scitools/default.nix
+++ b/pkgs/development/python-modules/scitools/default.nix
@@ -18,5 +18,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for scientific computing";
     homepage = https://github.com/hplgit/scitools;
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = with stdenv.lib.maintainers; [ jamtrott ];
   };
 }
