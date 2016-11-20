From: "Alex Dunn" <dunn.alex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: link git-credential-netrc into $out/bin
Date: Sun, 20 Nov 2016 15:45:35 +0000
Message-ID: <20573.patch.80bff0b45945@nixpkgs.nixlore.dev>
In-Reply-To: <20573@nixpkgs.nixlore.dev>
References: <20573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20573/commits/80bff0b45945f027a3b72daf898301c68bd1e678
X-GitHub-Login: dunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 9c44d420c136..cd737cdf4e6b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation {
       # Install contrib stuff.
       mkdir -p $out/share/git
       mv contrib $out/share/git/
+      ln -s "$out/share/git/contrib/credential/netrc/git-credential-netrc" $out/bin/
       mkdir -p $out/share/emacs/site-lisp
       ln -s "$out/share/git/contrib/emacs/"*.el $out/share/emacs/site-lisp/
       mkdir -p $out/etc/bash_completion.d
