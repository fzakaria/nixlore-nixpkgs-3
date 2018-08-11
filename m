From: "Bruno Chevalier" <bchevalier@nalys-group.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] criterion: init at 2.3.2
Date: Sat, 11 Aug 2018 18:03:12 +0000
Message-ID: <44911.patch.b2628f279465@nixpkgs.nixlore.dev>
In-Reply-To: <44911@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911/commits/b2628f279465b6514f05cead53e6f11c49403bac
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/criterion/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/criterion/default.nix

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
new file mode 100644
index 000000000000..2603abf29f90
--- /dev/null
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -0,0 +1,25 @@
+{stdenv, pkgconfig, fetchFromGitHub, cmake, dyncall, nanomsg, boxfort, csptr, libgit2} :
+
+stdenv.mkDerivation {
+  name = "criterion-2.3.2";
+  src = fetchFromGitHub {
+    owner = "Snaipe";
+    repo = "Criterion";
+    rev = "9b70365825aced7333d7867bb5c64c63919ce510";
+    sha256 = "1i1ccgrnsq8ka5a0hfipd48baya138m2v411myg6jqkhwknplzz9";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+  buildInputs = [ dyncall boxfort csptr nanomsg libgit2 ];
+
+  LIBGIT2_SYS_USE_PKG_CONFIG=1;
+
+  meta = {
+    homepage = "https://github.com/Snaipe/Criterion";
+    description = "A cross-platform C and C++ unit testing framework for the 21th century";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de111ee04b7e..67dfadd9d4c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8984,6 +8984,8 @@ with pkgs;
 
   coredumper = callPackage ../development/libraries/coredumper { };
 
+  criterion = callPackage ../development/libraries/criterion { };
+
   ctl = callPackage ../development/libraries/ctl { };
 
   ctpp2 = callPackage ../development/libraries/ctpp2 { };
