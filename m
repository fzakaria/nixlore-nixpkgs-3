From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.datalad: remove unused postFetch
Date: Tue, 29 Dec 2026 19:50:30 +0000
Message-ID: <609080.patch.ca357f3bbd68@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/ca357f3bbd68243b909fb478c4ede21100771132
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index b86b45e06fa9..63d808f59c02 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -58,12 +58,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-+iw9zRL8eyOGwlyHed8hyDkSJ91/DQZ2zwQ8Yj80sWM=";
   };
 
-  # Hash variance between Darwin and Linux
-  postFetch = ''
-    rm -rf docs
-    rm CLAUDE.md
-  '';
-
   postPatch = ''
     # Remove vendorized versioneer.py
     rm versioneer.py
