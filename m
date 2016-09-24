From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] emacs-markdown-toc: 0.0.8 -> 0.1.2
Date: Sat, 24 Sep 2016 00:36:23 +0000
Message-ID: <18907.patch.91671a601a94@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/91671a601a94b3a7913d3b3748f5341eeb5824b0
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index bcb3239dbcf9..cbe3a0394930 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -307,26 +307,6 @@ let
     };
   };
 
-  markdown-toc = melpaBuild rec {
-    pname = "markdown-toc";
-    version = "0.0.8";
-    src = fetchFromGitHub {
-      owner = "ardumont";
-      repo = pname;
-      rev = "06903e24457460a8964a978ace709c69afc36692";
-      sha256 = "07w0w9g81c6c404l3j7gb420wc2kjmah728w84mdymscdl5w3qyl";
-    };
-    packageRequires = [ markdown-mode dash s ];
-    files = [ "${pname}.el" ];
-    meta = {
-      description = "Generate a TOC in markdown file";
-      longDescription = ''
-        A simple mode to create TOC in a markdown file.
-      '';
-      license = gpl3Plus;
-    };
-  };
-
   moe-theme = melpaBuild rec {
     pname   = "moe-theme";
     version = "1.0";
