From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] guile-bytestructures: init at 1.0.7
Date: Sun, 09 Feb 2020 19:40:01 +0000
Message-ID: <79650.patch.309f191d23c2@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/309f191d23c2c1f39a1b0afb22041933cd9255f4
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-bytestructures/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-bytestructures/default.nix

diff --git a/pkgs/development/guile-modules/guile-bytestructures/default.nix b/pkgs/development/guile-modules/guile-bytestructures/default.nix
new file mode 100644
index 000000000000..61373fbdb002
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-bytestructures/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, guile }:
+stdenv.mkDerivation rec {
+  pname = "guile-bytestructures";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "TaylanUB";
+    repo = "scheme-bytestructures";
+    rev = "v${version}";
+    sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ guile ];
+
+  meta = with stdenv.lib; {
+    description = "Structured access to bytevector contents";
+    longDescription = ''
+      This library offers a system imitating the type system of the C
+      programming language, to be used on bytevectors. C's type system works on
+      raw memory, and ours works on bytevectors which are an abstraction over
+      raw memory in Scheme. The system is in fact more powerful than the C type
+      system, elevating types to first-class status.
+    '';
+    homepage = "https://github.com/TaylanUB/scheme-bytestructures";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1384d0526437..ab9876fe3941 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9548,6 +9548,8 @@ in
 
   gImageReader = callPackage ../applications/misc/gImageReader { };
 
+  guile-bytestructures = callPackage ../development/guile-modules/guile-bytestructures { };
+
   guile-cairo = callPackage ../development/guile-modules/guile-cairo { };
 
   guile-fibers = callPackage ../development/guile-modules/guile-fibers { };
