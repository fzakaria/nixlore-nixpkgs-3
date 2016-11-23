From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] terminator: fix after merge
Date: Wed, 23 Nov 2016 17:17:09 +0000
Message-ID: <20659.patch.d6ff63876159@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/d6ff63876159090cc4129d33ddd88304afc7fd74
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/terminator/default.nix b/pkgs/applications/misc/terminator/default.nix
index bac64066c4aa..32ef4f10818e 100644
--- a/pkgs/applications/misc/terminator/default.nix
+++ b/pkgs/applications/misc/terminator/default.nix
@@ -13,7 +13,7 @@ buildPythonApplication rec {
   nativeBuildInputs = [ file intltool ];
 
   pythonPath = with python2Packages; [
-    pygtk pygobject vte keybinder notify gettext pango
+    pygtk pygobject2 vte keybinder notify gettext pango
   ];
 
   postPatch = ''
