From: "Tomas Hlavaty" <tom@logand.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slime: added The Superior Lisp Interaction Mode for Emacs
Date: Wed, 04 Nov 2015 08:11:47 +0000
Message-ID: <10818.patch.b570c6f0cadd@nixpkgs.nixlore.dev>
In-Reply-To: <10818@nixpkgs.nixlore.dev>
References: <10818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10818/commits/b570c6f0caddb29e668ec080b3606ab99787562b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/slime/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs-modes/slime/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/slime/default.nix b/pkgs/applications/editors/emacs-modes/slime/default.nix
new file mode 100644
index 000000000000..4c6326425369
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/slime/default.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchFromGitHub, emacs}:
+
+stdenv.mkDerivation rec {
+  name = "slime";
+  src = fetchFromGitHub {
+    owner = "slime";
+    repo = "slime";
+    rev = "f80c997ee9408a73637057759120c5b37b55d781";
+    sha256 = "06ncqxzidmis6d7xsyi5pamg4pvifmc8l854xaa847rhagsvw7ax";
+  };
+  buildInputs = [emacs];
+  installPhase = ''
+    rm -rf CVS
+    mkdir -p $out/share/emacs/site-lisp
+    cp -r . $out/share/emacs/site-lisp
+  '';
+  meta = {
+    homepage = "https://common-lisp.net/project/slime/";
+    description = "The Superior Lisp Interaction Mode for Emacs";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ce9c2cf0925..9ebdb50c1d3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11399,6 +11399,8 @@ let
     xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
 
     cask = callPackage ../applications/editors/emacs-modes/cask { };
+
+    slime = callPackage ../applications/editors/emacs-modes/slime { };
   };
 
   emacs24Packages = recurseIntoAttrs (emacsPackagesGen emacs24 pkgs.emacs24Packages);
