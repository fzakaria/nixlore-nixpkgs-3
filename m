From: "Marco Maggesi" <maggesi@math.unifi.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ProofGeneral: Workaround for bug #458
Date: Tue, 23 Apr 2013 12:11:10 +0000
Message-ID: <485.patch.d9aa18843b5d@nixpkgs.nixlore.dev>
In-Reply-To: <485@nixpkgs.nixlore.dev>
References: <485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485/commits/d9aa18843b5d6e9e516b3362600339450605375d
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"ProofGeneral 4.2 byte-compilation fails with Emacs 24.2.90"
http://proofgeneral.inf.ed.ac.uk/trac/ticket/458
---
 .../editors/emacs-modes/proofgeneral/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/proofgeneral/default.nix b/pkgs/applications/editors/emacs-modes/proofgeneral/default.nix
index 6ac698ed75f5..3f974423fd70 100644
--- a/pkgs/applications/editors/emacs-modes/proofgeneral/default.nix
+++ b/pkgs/applications/editors/emacs-modes/proofgeneral/default.nix
@@ -17,6 +17,13 @@ stdenv.mkDerivation (rec {
            -e "s|^\(\(DEST_\)\?PREFIX\)=.*$|\1=$out|g ; \
                s|/sbin/install-info|install-info|g"
 
+
+       # Workaround for bug #458 
+       # ProofGeneral 4.2 byte-compilation fails with Emacs 24.2.90
+       # http://proofgeneral.inf.ed.ac.uk/trac/ticket/458
+       sed -i "Makefile" \
+       	   -e "s|(setq byte-compile-error-on-warn t)||g"
+
        sed -i "bin/proofgeneral" -e's/which/type -p/g'
 
        # @image{ProofGeneral} fails, so remove it.
