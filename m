From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 14:16:43 +0000
Message-ID: <6141.patch.26384b21f8f6@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141/commits/26384b21f8f621c0bf4b053dbbbb5795c6e3bcc4
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termite/terminfo.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/termite/terminfo.nix

diff --git a/pkgs/applications/misc/termite/terminfo.nix b/pkgs/applications/misc/termite/terminfo.nix
new file mode 100644
index 000000000000..56aa0f3a537e
--- /dev/null
+++ b/pkgs/applications/misc/termite/terminfo.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation rec {
+  name = "termite-terminfo-${version}";
+  version = "9";
+
+  src = fetchurl {
+    url = "https://github.com/thestinger/termite/archive/v${version}.tar.gz";
+    sha256 = "1gfwyfivmf50qba2x5vk3lq7ws2cbg1cv1ppbvc9p4nr4fw8al9j";
+  };
+
+  buildInputs = [ ncurses ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/terminfo
+    tic -x termite.terminfo -o $out/share/terminfo
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Just the terminfo for termite (A Simple VTE-based terminal)";
+    license = licenses.lgpl2Plus;
+    homepage = https://github.com/thestinger/termite/;
+    maintainers = [ maintainers.koral ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a592a7e566..afa222c0f21b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11320,6 +11320,8 @@ let
     vte = gnome3_12.vte-select-text;
    };
 
+  termite-terminfo = callPackage ../applications/misc/termite/terminfo.nix { };
+
   tesseract = callPackage ../applications/graphics/tesseract { };
 
   thinkingRock = callPackage ../applications/misc/thinking-rock { };
