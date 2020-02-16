From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.org-roam: init at 0.1.1
Date: Sun, 16 Feb 2020 17:48:04 +0000
Message-ID: <80280.patch.3ab3d2dce32c@nixpkgs.nixlore.dev>
In-Reply-To: <80280@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280/commits/3ab3d2dce32cee9c26cbba337c8c8f14f4472071
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/manual-packages.nix   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/manual-packages.nix b/pkgs/applications/editors/emacs-modes/manual-packages.nix
index c3c21b40a659..27008e4d5679 100644
--- a/pkgs/applications/editors/emacs-modes/manual-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/manual-packages.nix
@@ -110,6 +110,27 @@
   org-mac-link =
     callPackage ./org-mac-link { };
 
+  org-roam = melpaBuild rec {
+    pname = "org-roam";
+    version = "0.1.1";
+    src = pkgs.fetchFromGitHub {
+      owner = "jethrokuan";
+      repo = "org-roam";
+      rev = "v${version}";
+      sha256 = "0srbqx6i21qdb9cn2cx5fk8a4477xflfx0ybfbx95rwcciz20zn6";
+    };
+    recipe = pkgs.writeText "recipe" ''
+      (org-roam
+       :repo "jethrokuan/org-roam"
+       :fetcher github
+       :files ("*.el"))
+    '';
+    packageRequires = [ dash f s async ];
+    meta = {
+      license = gpl3;
+    };
+  };
+
   perl-completion =
     callPackage ./perl-completion { };
 
