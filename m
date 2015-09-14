From: "Oliver Dunkl" <oliver.dunkl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [emacs-packages]: engine-mode init at 1.0.0
Date: Mon, 14 Sep 2015 14:46:27 +0000
Message-ID: <9853.patch.410749d79572@nixpkgs.nixlore.dev>
In-Reply-To: <9853@nixpkgs.nixlore.dev>
References: <9853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9853/commits/410749d79572bfa7cba3b1730d0fa14324058a6a
X-GitHub-Login: odi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index af07706e03db..2600fe1b82a6 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -440,6 +440,22 @@ let self = _self // overrides;
     };
   };
 
+  engine-mode = melpaBuild rec {
+    pname = "engine-mode";
+    version = "1.0.0";
+    src = fetchFromGitHub {
+      owner  = "hrs";
+      repo   = "engine-mode";
+      rev    = "v${version}";
+      sha256 = "1dsa3r39ip20ddbw0m9vq8z3r4ahrxvb37adyqi4mbdgyr6fq6sw";
+    };
+
+    meta = {
+      description = "Minor mode for defining and querying search engines through Emacs";
+      license = gpl3Plus;
+    };
+  };
+
   epl = melpaBuild rec {
     pname   = "epl";
     version = "20140823";
@@ -1502,5 +1518,4 @@ let self = _self // overrides;
     meta = { license = gpl3Plus; };
   };
 
-
 }; in self
