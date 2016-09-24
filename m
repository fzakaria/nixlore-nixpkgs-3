From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] remove emacs-hi2
Date: Sat, 24 Sep 2016 00:36:15 +0000
Message-ID: <18907.patch.02999773a876@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/02999773a876538aa506739cc176bb6a0c23c36e
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7ffd12deeaac..be85ffa77ab7 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,22 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  # deprecated, part of haskell-mode now
-  hi2 = melpaBuild rec {
-    pname   = "hi2";
-    version = "1.0";
-    src = fetchFromGitHub {
-      owner  = "nilcons";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1s08sgbh5v59lqskd0s1dscs6dy7z5mkqqkabs3gd35agbfvbmlf";
-    };
-    meta = {
-      description = "Minor haskell-indentation mode for haskell-mode, 2nd try";
-      license = gpl3Plus;
-    };
-  };
-
   highlight-indentation = melpaBuild rec {
     pname = "highlight-indentation";
     version = "0.7.0";
