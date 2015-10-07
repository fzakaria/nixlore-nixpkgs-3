From: "David Kleuker" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: use example vimrc as default, fixes #10233
Date: Wed, 07 Oct 2015 20:40:31 +0000
Message-ID: <10278.patch.23d2968af277@nixpkgs.nixlore.dev>
In-Reply-To: <10278@nixpkgs.nixlore.dev>
References: <10278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10278/commits/23d2968af277befc073d4cb5063c9dc48e96666e
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index cb151548f79d..6c2ef5c889ef 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -31,7 +31,11 @@ stdenv.mkDerivation rec {
     "--enable-nls"
   ];
 
-  postInstall = "ln -s $out/bin/vim $out/bin/vi";
+  postInstall = ''
+    ln -s $out/bin/vim $out/bin/vi
+    # use cp if you want to edit the file
+    ln -s $out/share/vim/vim*/vimrc_example.vim $out/share/vim/vimrc
+  '';
 
   crossAttrs = {
     configureFlags = [
