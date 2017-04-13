From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgme: init at 0.6.1
Date: Thu, 13 Apr 2017 11:52:48 +0000
Message-ID: <24872.patch.3af491fb663c@nixpkgs.nixlore.dev>
In-Reply-To: <24872@nixpkgs.nixlore.dev>
References: <24872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24872/commits/3af491fb663c0d7c9ccb4ac085ef827573e683d2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/audio/libgme/default.nix            | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/audio/libgme/default.nix

diff --git a/pkgs/development/libraries/audio/libgme/default.nix b/pkgs/development/libraries/audio/libgme/default.nix
new file mode 100644
index 000000000000..23da2cd8be06
--- /dev/null
+++ b/pkgs/development/libraries/audio/libgme/default.nix
@@ -0,0 +1,15 @@
+{ stdenv, fetchFromBitbucket, cmake }:
+let
+  version = "0.6.1";
+in stdenv.mkDerivation {
+  name = "libgme-${version}";
+
+  src = fetchFromBitbucket {
+    owner = "mpyne";
+    repo = "game-music-emu";
+    rev = version;
+    sha256 = "04vwpv3pmjcil1jw5vcnlg45nch5awqs06y3xqdlp3ibx5i4k199";
+  };
+
+  buildInputs = [ cmake ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b732889ab2..e5337f2a6391 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9661,6 +9661,8 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
+  libgme = callPackage ../development/libraries/audio/libgme { };
+
   librdf_raptor = callPackage ../development/libraries/librdf/raptor.nix { };
 
   librdf_raptor2 = callPackage ../development/libraries/librdf/raptor2.nix { };
