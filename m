From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] slade-git: remove, stable is significantly ahead
Date: Sat, 09 Nov 2019 23:19:39 +0000
Message-ID: <73145.patch.268b2a6b22b5@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/268b2a6b22b5a9111d27fe5b6cbedb5113f5e10f
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to have be done in anticipation of the 3.1.2 release
which has come and gone
  stable is at 3.1.7 and master is only 6 commits ahead
---
 pkgs/applications/misc/slade/git.nix | 26 --------------------------
 pkgs/top-level/all-packages.nix      |  4 ----
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/applications/misc/slade/git.nix

diff --git a/pkgs/applications/misc/slade/git.nix b/pkgs/applications/misc/slade/git.nix
deleted file mode 100644
index 9ee30d347b0a..000000000000
--- a/pkgs/applications/misc/slade/git.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, wxGTK, gtk2, sfml, fluidsynth, curl, freeimage, ftgl, glew, zip }:
-
-stdenv.mkDerivation {
-  name = "slade-git-3.1.2.2018.01.29";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = "f7409c504b40c4962f419038db934c32688ddd2e";
-    sha256 = "14icxiy0r9rlcc10skqs1ylnxm1f0f3irhzfmx4sazq0pjv5ivld";
-  };
-
-  cmakeFlags = ["-DNO_WEBVIEW=1"];
-  nativeBuildInputs = [ cmake pkgconfig zip ];
-  buildInputs = [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Doom editor";
-    homepage = http://slade.mancubus.net/;
-    license = licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    maintainers = with maintainers; [ ertes ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0a90562ebd1..682152c9f0c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2801,10 +2801,6 @@ in
     wxGTK = wxGTK30.override { withWebKit = true; };
   };
 
-  sladeUnstable = callPackage ../applications/misc/slade/git.nix {
-    wxGTK = wxGTK30;
-  };
-
   drive = callPackage ../applications/networking/drive { };
 
   driftnet = callPackage ../tools/networking/driftnet {};
