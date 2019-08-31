From: "Mikhail Klementev" <blame@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackagesNg.telega: Add server binary to the default search path
Date: Sat, 31 Aug 2019 14:27:39 +0000
Message-ID: <67833.patch.e93f6dccfc98@nixpkgs.nixlore.dev>
In-Reply-To: <67833@nixpkgs.nixlore.dev>
References: <67833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67833/commits/e93f6dccfc984aaf9d28d0daa82ce459f7fbbb0b
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 12cc2c571d8b..3987049ad62b 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -248,6 +248,11 @@ env NIXPKGS_ALLOW_BROKEN=1 nix-instantiate --show-trace ../../../../ -A emacsPac
 
           buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
 
+          postPatch = ''
+            substituteInPlace telega-server.el \
+              --replace "telega-directory exec-path" "\"$out/bin\" exec-path"
+          '';
+
           postBuild = ''
             cd source/server
             make
