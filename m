From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] emacs-org-trello: 0.7.5 -> 0.7.9
Date: Sat, 24 Sep 2016 00:36:28 +0000
Message-ID: <18907.patch.bbef38f81dcd@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/bbef38f81dcd7d571f824d2893f504395404df80
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 22 ----------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b3ba1cf7a84c..26f19f9f9b90 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,28 +311,6 @@ let
     inherit lib;
   };
 
-  org-trello = melpaBuild rec {
-    pname = "org-trello";
-    version = "0.7.5";
-    src = fetchFromGitHub {
-      owner = "org-trello";
-      repo = pname;
-      rev = "3718ed704094e5e5a491749f1f722d76ba4b7d73";
-      sha256 = "1561nxjva8892via0l8315y3fih4r4q9gzycmvh33db8gqzq4l86";
-    };
-    packageRequires = [ request-deferred deferred dash-functional s ];
-    files = [ "org-trello*.el" ];
-    meta = {
-      description = "Org minor mode - 2-way sync org & trello";
-      longDescription = ''
-        Org-trello is an emacs minor mode that extends org-mode with
-        Trello abilities.
-      '';
-      homepage = https://org-trello.github.io/;
-      license = gpl3Plus;
-    };
-  };
-
   parsebib = melpaBuild rec {
     pname = "parsebib";
     version = "20151006";
