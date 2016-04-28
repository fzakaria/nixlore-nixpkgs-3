From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torbutton: remove expression
Date: Thu, 28 Apr 2016 21:45:06 +0000
Message-ID: <15066.patch.e6fbe412ec7d@nixpkgs.nixlore.dev>
In-Reply-To: <15066@nixpkgs.nixlore.dev>
References: <15066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15066/commits/e6fbe412ec7d92f6aaddbb2c1356fe844fd3d767
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not updated for years.  Also, using torbutton without the tor browser
bundle is not recommended.
---
 pkgs/tools/security/torbutton/default.nix | 34 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/tools/security/torbutton/default.nix

diff --git a/pkgs/tools/security/torbutton/default.nix b/pkgs/tools/security/torbutton/default.nix
deleted file mode 100644
index 05bab06d3827..000000000000
--- a/pkgs/tools/security/torbutton/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, fetchgit, zip }:
-stdenv.mkDerivation rec {
-
-  name = "torbutton-${version}.xpi";
-  version = "1.6.1";
-
-  src = fetchgit {
-    url = https://git.torproject.org/torbutton.git;
-    rev = "refs/tags/${version}";
-    sha256 = "0ypzrl8nhckrgh45rcwsjds1jnzz3w5nr09b926a4h3a5njammlv";
-  };
-
-  buildInputs = [ zip ];
-
-  buildPhase = ''
-    mkdir pkg
-    ./makexpi.sh
-  '';
-
-  installPhase = "cat pkg/*.xpi > $out";
-
-  meta = with stdenv.lib; {
-    homepage = https://www.torproject.org/torbutton/;
-    description = "Part of the Tor Browser Bundle";
-    longDescription = ''
-      The component in Tor Browser Bundle that takes care of application-level
-      security and privacy concerns in Firefox. To keep you safe, Torbutton
-      disables many types of active content.
-    '';
-    license = licenses.mit;
-    maintainers = [ maintainers.phreedom ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a050c2f86e56..4d26cf8d62f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3460,8 +3460,6 @@ in
 
   tor-arm = callPackage ../tools/security/tor/tor-arm.nix { };
 
-  torbutton = callPackage ../tools/security/torbutton { };
-
   torbrowser = callPackage ../tools/security/tor/torbrowser.nix {
     inherit (xorg) libXrender libX11 libXext libXt;
   };
