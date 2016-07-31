From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tecoc: init at 20150606
Date: Sun, 31 Jul 2016 19:27:24 +0000
Message-ID: <17408.patch.bcb98e2ce18e@nixpkgs.nixlore.dev>
In-Reply-To: <17408@nixpkgs.nixlore.dev>
References: <17408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17408/commits/bcb98e2ce18e32d9e9118ff4fa78a763d2f930bd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TECOC is a portable C clone of the good old TECO editor.
---
 pkgs/applications/editors/tecoc/default.nix | 56 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/editors/tecoc/default.nix

diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
new file mode 100644
index 000000000000..a3f58012e534
--- /dev/null
+++ b/pkgs/applications/editors/tecoc/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, fetchgit
+, ncurses }:
+
+stdenv.mkDerivation rec {
+
+  name = "tecoc-git-${version}";
+  version = "20150606";
+
+  src = fetchgit {
+    url = "https://github.com/blakemcbride/TECOC.git";
+    rev = "d7dffdeb1dfb812e579d6d3b518545b23e1b50cb";
+    sha256 = "11zfa73dlx71c0hmjz5n3wqcvk6082rpb4sss877nfiayisc0njj";
+  };
+
+  buildInputs = [ ncurses ];
+
+  configurePhase = ''
+    cp src/makefile.linux src/Makefile    
+  '';
+  buildPhase = ''
+    make CC=${stdenv.cc}/bin/cc -C src/
+  '';
+  installPhase = ''
+    mkdir -p $out/bin $out/share/doc/${name} $out/lib/teco/macros
+    cp src/tecoc $out/bin
+    cp src/aaout.txt doc/* $out/share/doc/${name}
+    cp lib/* lib2/* $out/lib/teco/macros
+    (cd $out/bin
+     ln -s tecoc Make
+     ln -s tecoc mung
+     ln -s tecoc teco
+     ln -s tecoc Inspect )
+  '';
+	
+  meta = with stdenv.lib; {
+    description = "A clone of the good old TECO editor";
+    longDescription = ''
+      For those who don't know: TECO is the acronym of Tape Editor and
+      COrrector (because it was a paper tape edition tool in its debut 
+      days). Now the acronym follows after Text Editor and Corrector, 
+      or Text Editor Character-Oriented.
+      
+      TECO is a character-oriented text editor, originally developed
+      bu Dan Murphy at MIT circa 1962. It is also a Turing-complete
+      imperative interpreted programming language for text
+      manipulation, done via user-loaded sets of macros. In fact, Emacs
+      was born as a set of Editor MACroS for TECO.
+
+      TECOC is a portable C implementation of TECO-11.
+ '';
+    homepage = https://github.com/blakemcbride/TECOC;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
+# TODO: test in other platforms - especially Darwin
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 313d0bd86628..f7a1e4966f09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14572,6 +14572,8 @@ in
 
   ssvnc = callPackage ../applications/networking/remote/ssvnc { };
 
+  tecoc = callPackage ../applications/editors/tecoc { };
+
   viber = callPackage ../applications/networking/instant-messengers/viber { };
 
   sonic-pi = callPackage ../applications/audio/sonic-pi {
