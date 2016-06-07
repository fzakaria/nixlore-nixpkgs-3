From: "Rahul Gopinath" <gopinath@eecs.oregonstate.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon: Init at 9.5.1
Date: Tue, 07 Jun 2016 07:58:45 +0000
Message-ID: <16036.patch.b4e86b0fdd7e@nixpkgs.nixlore.dev>
In-Reply-To: <16036@nixpkgs.nixlore.dev>
References: <16036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16036/commits/b4e86b0fdd7ea5ec16c61aa2530c453ae6527aba
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon is a very high level general-purpose programming language with
extensive features for processing strings (text) and data structures.
---
 .../interpreters/icon-lang/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/interpreters/icon-lang/default.nix

diff --git a/pkgs/development/interpreters/icon-lang/default.nix b/pkgs/development/interpreters/icon-lang/default.nix
new file mode 100644
index 000000000000..7c749ad9a452
--- /dev/null
+++ b/pkgs/development/interpreters/icon-lang/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, libX11, libXt }:
+
+stdenv.mkDerivation rec {
+  name = "icon-${version}";
+  version = "9.5.1";
+  src = fetchFromGitHub {
+    rev = "39d7438e8d23ccfe20c0af8bbbf61e34d9c715e9";
+    owner = "gtownsend";
+    repo = "icon";
+    sha256 = "1gkvj678ldlr1m5kjhx6zpmq11nls8kxa7pyy64whgakfzrypynw";
+  };
+  buildInputs = [ libX11 libXt ];
+
+  configurePhase = ''
+    make X-Configure name=linux
+  '';
+
+  installPhase = ''
+    make Install dest=$out
+  '';
+
+  meta = with stdenv.lib; {
+    description = ''A very high level general-purpose programming language'';
+    maintainers = with maintainers; [ vrthra ];
+    platforms = platforms.linux;
+    license = licenses.publicDomain;
+    homepage = http://www.cs.arizona.edu/icon/;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec6b5e830654..f1950fb6ed5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6834,6 +6834,8 @@ in
 
   gio-sharp = callPackage ../development/libraries/gio-sharp { };
 
+  icon-lang = callPackage ../development/interpreters/icon-lang { };
+
   libgit2 = callPackage ../development/libraries/git2 (
     stdenv.lib.optionalAttrs stdenv.isDarwin {
       inherit (darwin) libiconv;
