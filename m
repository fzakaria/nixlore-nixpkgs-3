From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anki: ignore tests via pytest arguments
Date: Mon, 13 Nov 2017 03:43:35 +0000
Message-ID: <31582.patch.78280ebcf8ab@nixpkgs.nixlore.dev>
In-Reply-To: <31582@nixpkgs.nixlore.dev>
References: <31582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31582/commits/78280ebcf8ab815d58783ae845bdad2a255e6c9e
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index b7041159ae3c..b898fa1bbc57 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -73,18 +73,15 @@ in buildPythonPackage rec {
 
       # Remove QT translation files. We'll use the standard QT ones.
       rm "locale/"*.qm
-
-      # Skip tests using network
-      rm tests/test_sync.py
-      rm tests/test_upgrade.py
     '';
 
     # UTF-8 locale needed for testing
     LC_ALL = "en_US.UTF-8";
 
     checkPhase = ''
-      # Anki writes some files to $HOME during tests
-      env HOME=$TMP pytest
+      # - Anki writes some files to $HOME during tests
+      # - Skip tests using network
+      env HOME=$TMP pytest --ignore tests/test_sync.py
     '';
 
     installPhase = ''
