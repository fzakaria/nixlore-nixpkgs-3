From: "Periklis Tsirakidis" <periklis.tsirakidis@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orgit: add git to native build inputs
Date: Sat, 21 Jul 2018 15:46:42 +0000
Message-ID: <43901.patch.2bf47aa2b8f8@nixpkgs.nixlore.dev>
In-Reply-To: <43901@nixpkgs.nixlore.dev>
References: <43901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43901/commits/2bf47aa2b8f8afb3e1a9dda71bbaea1d05202627
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 3d4321586515..e8e69dcfbb30 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -151,6 +151,13 @@ self:
       # missing OCaml
       ocp-indent = markBroken super.ocp-indent;
 
+      orgit =
+        (super.orgit.overrideAttrs (attrs: {
+          # searches for Git at build time
+          nativeBuildInputs =
+            (attrs.nativeBuildInputs or []) ++ [ external.git ];
+         }));
+
       # upstream issue: missing dependency
       org-readme = markBroken super.org-readme;
 
