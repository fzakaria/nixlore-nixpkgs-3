From: "Tomas Hlavaty" <tom@logand.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paredit: init at 25
Date: Fri, 06 Nov 2015 21:06:04 +0000
Message-ID: <10850.patch.24dc08591663@nixpkgs.nixlore.dev>
In-Reply-To: <10850@nixpkgs.nixlore.dev>
References: <10850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10850/commits/24dc08591663d7ea345f59eca264985e7356cbac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d36100ab5668..b89cabd4d311 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1238,6 +1238,21 @@ let self = _self // overrides;
     };
   };
 
+  paredit = trivialBuild rec {
+    pname = "paredit-${version}";
+    version = "25";
+    src = fetchgit {
+      url = http://mumble.net/~campbell/git/paredit.git/;
+      rev = "9a696fdcce87c9d9eec4569a9929d0300ac6ae5c";
+      sha256 = "13wjqimp2s6pwcqix8pmsrk76bq1cxlnwmj3m57bb5y60y67vp9l";
+    };
+    meta = {
+      homepage = http://www.emacswiki.org/emacs/ParEdit;
+      description = "Minor Emacs mode for structured editing of S-expression data";
+      license = gpl3Plus;
+    };
+  };
+
   perspective = melpaBuild rec {
     pname   = "perspective";
     version = "1.12";
