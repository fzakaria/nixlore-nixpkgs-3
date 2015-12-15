From: "Pascal Wittmann" <PascalWittmann@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Merge pull request #10850 from tohl/master
Date: Tue, 15 Dec 2015 20:44:22 +0000
Message-ID: <11752.patch.04b5dadc6bf1@nixpkgs.nixlore.dev>
In-Reply-To: <11752@nixpkgs.nixlore.dev>
References: <11752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11752/commits/04b5dadc6bf129a35b97e686a33064fa5aa61f80
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paredit: added Minor Emacs mode for performing structured editing of …
---
 pkgs/top-level/emacs-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index fc75417ec897..6c159a47779c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1225,6 +1225,21 @@ let self = _self // overrides;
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
