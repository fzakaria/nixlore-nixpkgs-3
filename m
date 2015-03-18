From: "Thomas Morgan" <tlm@ziiuu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbdb-vcard-export: new package
Date: Wed, 18 Mar 2015 06:59:47 +0000
Message-ID: <6870.patch.c2c33d5a57ab@nixpkgs.nixlore.dev>
In-Reply-To: <6870@nixpkgs.nixlore.dev>
References: <6870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6870/commits/c2c33d5a57abf03c873beee03702911cf73686df
X-GitHub-Login: thomas-morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs extension for exporting BBDB as vCard files.
---
 .../emacs-modes/bbdb-vcard-export/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs-modes/bbdb-vcard-export/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/bbdb-vcard-export/default.nix b/pkgs/applications/editors/emacs-modes/bbdb-vcard-export/default.nix
new file mode 100644
index 000000000000..c1ae6f1ab68e
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/bbdb-vcard-export/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchgit, emacs, bbdb }:
+
+stdenv.mkDerivation rec {
+  name = "bbdb-vcard-export-1e16c";
+
+  src = fetchgit {
+    url = "https://github.com/emacsmirror/bbdb-vcard-export.git";
+    rev = "1e16ccbc1d070eac861886ef4b5a5643ec24fe74";
+    sha256 = "1z6kn54gzx43wjv5vsm4bqd2zn86w5zxy59j2nqrgfi5wfz5pnd1";
+  };
+
+  buildInputs = [ emacs bbdb ];
+
+  buildPhase = ''
+    emacs -L "${bbdb}/share/emacs/site-lisp" --batch \
+      -f batch-byte-compile *.el
+  '';
+
+  installPhase = ''
+    install -d $out/share/emacs/site-lisp
+    install *.el *.elc $out/share/emacs/site-lisp
+  '';
+
+  meta = {
+    description = "Export BBDB as vCard files";
+    homepage = http://www.emacswiki.org/emacs/bbdb-vcard-export.el;
+    license = stdenv.lib.licenses.gpl2Plus;
+
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8180ebd7097f..08060ad70149 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10107,6 +10107,8 @@ let
 
     bbdb3 = callPackage ../applications/editors/emacs-modes/bbdb/3.nix {};
 
+    bbdbVcardExport = callPackage ../applications/editors/emacs-modes/bbdb-vcard-export { };
+
     cedet = callPackage ../applications/editors/emacs-modes/cedet { };
 
     calfw = callPackage ../applications/editors/emacs-modes/calfw { };
