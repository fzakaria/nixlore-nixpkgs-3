From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] foliate: reviewer suggestions, thanks!
Date: Tue, 09 Jul 2019 17:32:37 +0000
Message-ID: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536/commits/90e2e171e506e488da250e7c4164710b70a13196
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* whitespace
* use license (gpl3Plus) in source headers
* drop convenience alias, let upstream be unfriendly if it wants
---
 pkgs/applications/office/foliate/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index 08bd824f4afd..48bdf820d647 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
     wrapGAppsHook
     hicolor-icon-theme
   ];
+
   buildInputs = [
     glib
     gtk3
@@ -67,15 +68,12 @@ stdenv.mkDerivation rec {
   postInstall = ''
     sed -e $'2iimports.package._findEffectiveEntryPointName = () => \'com.github.johnfactotum.Foliate\' ' \
       -i $out/bin/com.github.johnfactotum.Foliate
-
-    # Also, create alias for sane usage from commandline, sheesh:
-    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
   '';
 
   meta = with stdenv.lib; {
     description = "Simple and modern GTK eBook reader";
     homepage = "https://johnfactotum.github.io/foliate/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dtzWill ];
   };
 }
