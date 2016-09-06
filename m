From: "Periklis Tsirakidis" <periklis.tsirakidis@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Replace sed calls by substituteInPlace
Date: Tue, 06 Sep 2016 14:23:46 +0000
Message-ID: <18363.patch.6c822495139d@nixpkgs.nixlore.dev>
In-Reply-To: <18363@nixpkgs.nixlore.dev>
References: <18363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18363/commits/6c822495139db92b7ed06abfe0a7689827c57c3e
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/macport-25.1.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/macport-25.1.nix b/pkgs/applications/editors/emacs/macport-25.1.nix
index 5666b368f4ec..81e77c725d9c 100644
--- a/pkgs/applications/editors/emacs/macport-25.1.nix
+++ b/pkgs/applications/editors/emacs/macport-25.1.nix
@@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patch -p1 < patch-mac
-    sed -i 's|/usr/share/locale|${gettext}/share/locale|g' lisp/international/mule-cmds.el
+    substituteInPlace lisp/international/mule-cmds.el \
+      --replace /usr/share/locale ${gettext}/share/locale
   '';
 
   configureFlags = [
