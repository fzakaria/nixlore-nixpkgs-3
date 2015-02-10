From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.helm: add package 1.6.7
Date: Tue, 10 Feb 2015 22:04:01 +0000
Message-ID: <6293.patch.deb99b421e1e@nixpkgs.nixlore.dev>
In-Reply-To: <6293@nixpkgs.nixlore.dev>
References: <6293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6293/commits/deb99b421e1e10542246baefde4e95bba4454d71
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/helm/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs-modes/helm/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/helm/default.nix b/pkgs/applications/editors/emacs-modes/helm/default.nix
new file mode 100644
index 000000000000..e53c0a482eae
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/helm/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, emacs, texinfo }:
+
+stdenv.mkDerivation rec {
+  name = "helm-mode-${version}";
+  version = "1.6.7";
+
+  src = fetchFromGitHub {
+    owner = "emacs-helm";
+    repo = "helm";
+    rev = "v${version}";
+    sha256 = "0h6srlc1274jfgfv7hlwfwigdlyyzh6af2c3jiqsdngix1f0xs0i";
+  };
+
+  buildInputs = [ emacs texinfo ];
+
+  installPhase = ''
+    mkdir -p $out/share/emacs/site-lisp
+    cp *.el *.elc $out/share/emacs/site-lisp/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://emacs-helm.github.com/helm";
+    description = "Emacs incremental completion and selection narrowing framework";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9008ae5b4429..bad214e70fe7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9920,6 +9920,8 @@ let
     haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
     haskellModeGit = lowPrio (callPackage ../applications/editors/emacs-modes/haskell/git.nix { });
 
+    helm = callPackage ../applications/editors/emacs-modes/helm { };
+
     hsc3Mode = callPackage ../applications/editors/emacs-modes/hsc3 { };
 
     hol_light_mode = callPackage ../applications/editors/emacs-modes/hol_light { };
