From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdown-toc: init at 0.0.8
Date: Sat, 12 Sep 2015 16:48:27 +0000
Message-ID: <9831.patch.17730286fe88@nixpkgs.nixlore.dev>
In-Reply-To: <9831@nixpkgs.nixlore.dev>
References: <9831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9831/commits/17730286fe88bab6685002acb4ffac783686825f
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b8a609fb83a6..d6bcbcbda53c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -982,6 +982,27 @@ let self = _self // overrides;
     meta = { license = gpl3Plus; };
   };
 
+  markdown-toc = melpaBuild rec {
+    pname = "markdown-toc";
+    version = "0.0.8";
+    src = fetchFromGitHub {
+      owner = "ardumont";
+      repo = pname;
+      rev = "06903e24457460a8964a978ace709c69afc36692";
+      sha256 = "07w0w9g81c6c404l3j7gb420wc2kjmah728w84mdymscdl5w3qyl";
+    };
+    packageRequires = [ markdown-mode dash s ];
+    files = [ "${pname}.el" ];
+    meta = {
+      description = "Generate a TOC in markdown file";
+      longDescription = ''
+        A simple mode to create TOC in a markdown file.
+      '';
+      homepage = https://github.com/ardumont/mardown-toc;
+      license = gpl3Plus;
+    };
+  };
+
   moe-theme = melpaBuild rec {
     pname   = "moe-theme";
     version = "1.0";
