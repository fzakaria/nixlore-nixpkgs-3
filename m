From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-unstable: init at 2.19.24
Date: Sun, 26 Feb 2017 10:30:05 +0000
Message-ID: <23206.patch.de597b03f795@nixpkgs.nixlore.dev>
In-Reply-To: <23206@nixpkgs.nixlore.dev>
References: <23206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23206/commits/de597b03f7953c9740a4c8615b0ab50b94c5e7c9
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/unstable.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/misc/lilypond/unstable.nix

diff --git a/pkgs/misc/lilypond/unstable.nix b/pkgs/misc/lilypond/unstable.nix
new file mode 100644
index 000000000000..d16102df9278
--- /dev/null
+++ b/pkgs/misc/lilypond/unstable.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, guile, rsync, lilypond }:
+
+with stdenv.lib;
+
+overrideDerivation lilypond (p: rec {
+  majorVersion = "2.19";
+  minorVersion = "24";
+  version="${majorVersion}.${minorVersion}";
+  name = "lilypond-${version}";
+
+  src = fetchurl {
+    url = "http://download.linuxaudio.org/lilypond/sources/v${majorVersion}/lilypond-${version}.tar.gz";
+    sha256 = "0wd57swrfc2nvkj10ipdbhq6gpnckiafg2b2kpd8aydsyp248iln";
+  };
+
+  configureFlags = [ "--disable-documentation" "--with-fonts-dir=${p.urwfonts}"];
+
+  buildInputs = p.buildInputs ++ [ rsync ];
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e91132586951..4c5c10bc3f60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17569,6 +17569,7 @@ with pkgs;
   kops = callPackage ../applications/networking/cluster/kops { };
 
   lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };
+  lilypond-unstable = callPackage ../misc/lilypond/unstable.nix { guile = guile_1_8; };
 
   mailcore2 = callPackage ../development/libraries/mailcore2 { };
 
