From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] terminator: fix build fix \o/
Date: Wed, 05 Oct 2016 15:05:44 +0000
Message-ID: <19263.patch.79f5edd4ec6f@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/79f5edd4ec6f5192e3bd7df598e38bf11217d413
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/terminator/default.nix b/pkgs/applications/misc/terminator/default.nix
index f18fcf7871c5..bac64066c4aa 100644
--- a/pkgs/applications/misc/terminator/default.nix
+++ b/pkgs/applications/misc/terminator/default.nix
@@ -10,7 +10,7 @@ buildPythonApplication rec {
     sha256 = "1h965z06dsfk38byyhnsrscd9r91qm92ggwgjrh7xminzsgqqv8a";
   };
 
-  nativeBuildInputs = [ file ];
+  nativeBuildInputs = [ file intltool ];
 
   pythonPath = with python2Packages; [
     pygtk pygobject vte keybinder notify gettext pango
