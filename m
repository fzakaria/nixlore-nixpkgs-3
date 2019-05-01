From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pplatex- tex error pretty printer
Date: Wed, 01 May 2019 19:37:23 +0000
Message-ID: <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
In-Reply-To: <60666@nixpkgs.nixlore.dev>
References: <60666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60666/commits/53a6cabf33ddf807364e973dce3816ec50974834
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and currently using on my local computer
---
 .../tools/typesetting/tex/pplatex/default.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/pplatex/default.nix

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
new file mode 100644
index 000000000000..14c1d93c45fd
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -0,0 +1,40 @@
+with 
+  import <nixpkgs> {}
+;
+
+stdenv.mkDerivation {
+  name = "pplatex";
+  version = "1.0-rc2";
+
+  src = fetchFromGitHub {
+    owner = "stefanhepp";
+    repo = "pplatex";
+    rev = "25bf7e121178f1fee2452b4fa9961248a045a387";
+    sha256 = "0xw7nvi2l15iyp9sm8vmmqghi54v99bcivqvx89f5v2gw0kw47k3";
+  };
+
+  buildInputs = 
+  [
+    pkgs.cmake
+    pkgs.gnumake
+    pkgs.pkgconfig
+    pkgs.pcre 
+    pkgs.texlive.combined.scheme-small 
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/pplatex $out/bin
+  '';
+  
+    meta = {
+    description = "TeX/LaTeX family error parser";
+    longDescription = ''
+      pplatex is a program that displays errors from TeX/LaTeX family programs in a user friendly format.
+    '';
+    homepage = https://github.com/stefanhepp/pplatex;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.srgom ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
