From: "Immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update texlive.xml
Date: Thu, 28 Nov 2019 18:24:54 +0000
Message-ID: <74519.patch.07c04893d8ad@nixpkgs.nixlore.dev>
In-Reply-To: <74519@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519/commits/07c04893d8ad3535e317209cbdf8019f6bb640fc
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.xml | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
index 57a535967e52..6ae46bb98335 100644
--- a/doc/languages-frameworks/texlive.xml
+++ b/doc/languages-frameworks/texlive.xml
@@ -65,12 +65,11 @@ nix-repl> texlive.collection-<TAB>
     You may find that you need to add your own package to the combination. This is currently not handled in a user-friendly way by the combine function. Here is a hackish way to do it, as an example:
 <programlisting>
 let
-  customDerivation = runCommand "customDerivation" {
+  customDerivation = stdenvNoCC.mkDerivation {
+    # build your derivation here, its output should have folder structure
+    # similar to what would be expected in /usr/share/texmf in a regular OS.
     passthru = { tlType = "run"; pname = "customDerivation"; };
-  } ''
-  # build your derivation here, its output should have folder structure
-  # similar to what would be expected in /usr/share/texmf in a regular OS.
-  '';
+  };
 in
   texlive.combine {
     # inherit (texlive) whatever-you-want;
