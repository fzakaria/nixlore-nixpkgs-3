From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Merge pull request #10818 from tohl/master
Date: Tue, 15 Dec 2015 20:44:21 +0000
Message-ID: <11752.patch.01c0ab4bf5f7@nixpkgs.nixlore.dev>
In-Reply-To: <11752@nixpkgs.nixlore.dev>
References: <11752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11752/commits/01c0ab4bf5f7b9b1f9bf67bd1d8b024a78142799
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slime: added The Superior Lisp Interaction Mode for Emacs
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
index f0dd77379fb1..dfcb62d750c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11429,6 +11429,8 @@ let
     xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
 
     cask = callPackage ../applications/editors/emacs-modes/cask { };
+
+    slime = callPackage ../applications/editors/emacs-modes/slime { };
   };
 
   emacs24Packages = recurseIntoAttrs (emacsPackagesGen emacs24 pkgs.emacs24Packages);
