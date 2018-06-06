From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminfo-extra: init
Date: Wed, 06 Jun 2018 07:38:50 +0000
Message-ID: <41544.patch.d62364e4d3ad@nixpkgs.nixlore.dev>
In-Reply-To: <41544@nixpkgs.nixlore.dev>
References: <41544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41544/commits/d62364e4d3ad9dc4312954a626cfeaeee6211373
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/terminfo-extra/default.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/data/misc/terminfo-extra/default.nix

diff --git a/pkgs/data/misc/terminfo-extra/default.nix b/pkgs/data/misc/terminfo-extra/default.nix
new file mode 100644
index 000000000000..dda96e7ac6e2
--- /dev/null
+++ b/pkgs/data/misc/terminfo-extra/default.nix
@@ -0,0 +1,12 @@
+{ rxvt_unicode, st, runCommandNoCC, ncurses }:
+runCommandNoCC "terminfo-extra" {
+  nativeBuildInputs = [ ncurses ];
+  srcs = [ rxvt_unicode.src st.src ];
+  sourceRoot = ".";
+} ''
+  unpackPhase
+
+  mkdir -p $out/share/terminfo
+  tic -xo $out/share/terminfo */doc/etc/rxvt-unicode.terminfo
+  tic -xo $out/share/terminfo */st.info
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99c3324e0673..20e2fc7e4bdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14667,6 +14667,8 @@ with pkgs;
 
   stix-two = callPackage ../data/fonts/stix-two { };
 
+  terminfo-extra = callPackage ../data/misc/terminfo-extra { };
+
   inherit (callPackages ../data/fonts/gdouros { })
     symbola aegyptus akkadian anatolian maya unidings musica analecta textfonts aegan abydos;
 
