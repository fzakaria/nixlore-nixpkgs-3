From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mnemosyne: Add pyopengl to silence OpenGL warning
Date: Fri, 10 Apr 2020 23:56:58 +0000
Message-ID: <84954.patch.4ea30958a83e@nixpkgs.nixlore.dev>
In-Reply-To: <84954@nixpkgs.nixlore.dev>
References: <84954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84954/commits/4ea30958a83e39ef65682875069dbc1d330b31cd
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mnemosyne/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index ca4ca3c1f10d..46e8ea9a8467 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -17,13 +17,14 @@ python.pkgs.buildPythonApplication rec {
   buildInputs = [ anki ];
 
   propagatedBuildInputs = with python.pkgs; [
+    cheroot
+    cherrypy
     googletrans
     gtts
-    pyqtwebengine
-    pyqt5
     matplotlib
-    cherrypy
-    cheroot
+    pyopengl
+    pyqt5
+    pyqtwebengine
     webob
   ];
 
