From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] misc pkgs: Duplicate Perl dependencies
Date: Wed, 30 Aug 2017 22:07:54 +0000
Message-ID: <28769.patch.8c491e9d5811@nixpkgs.nixlore.dev>
In-Reply-To: <28769@nixpkgs.nixlore.dev>
References: <28769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28769/commits/8c491e9d5811f2ae3339f4b703cb9f25a9583aee
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, it's hard to tell when Perl is actually needed at build-
time, vs when it isn't but the configure script wants to run it anyways
to figure out something (version, presence of perl module, etc).
---
 pkgs/development/perl-modules/generic/default.nix | 3 ++-
 pkgs/development/tools/misc/help2man/default.nix  | 2 +-
 pkgs/development/tools/misc/texinfo/5.2.nix       | 2 ++
 pkgs/development/tools/misc/texinfo/6.3.nix       | 2 ++
 4 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 9e21a141c728..8415487d018a 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -1,6 +1,6 @@
 perl:
 
-{ buildInputs ? [], name, ... } @ attrs:
+{ nativeBuildInputs ? [], buildInputs ? [], name, ... } @ attrs:
 
 perl.stdenv.mkDerivation (
   {
@@ -27,6 +27,7 @@ perl.stdenv.mkDerivation (
   {
     name = "perl-" + name;
     builder = ./builder.sh;
+    nativeBuildInputs = nativeBuildInputs ++ [ perl ];
     buildInputs = buildInputs ++ [ perl ];
   }
 )
diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
index ada2dd1a89a1..96230677f709 100644
--- a/pkgs/development/tools/misc/help2man/default.nix
+++ b/pkgs/development/tools/misc/help2man/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0lvp4306f5nq08f3snffs5pp1zwv8l35z6f5g0dds51zs6bzdv6l";
   };
 
-  nativeBuildInputs = [ makeWrapper gettext LocaleGettext ];
+  nativeBuildInputs = [ makeWrapper gettext perl LocaleGettext ];
   buildInputs = [ perl LocaleGettext ];
 
   doCheck = false;                                # target `check' is missing
diff --git a/pkgs/development/tools/misc/texinfo/5.2.nix b/pkgs/development/tools/misc/texinfo/5.2.nix
index 571af764fcf7..4e3220eb0c2d 100644
--- a/pkgs/development/tools/misc/texinfo/5.2.nix
+++ b/pkgs/development/tools/misc/texinfo/5.2.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "1njfwh2z34r2c4r0iqa7v24wmjzvsfyz4vplzry8ln3479lfywal";
   };
 
+  # TODO(@Ericson2314): Not sure whether Perl is actually needed at build-time.
+  nativeBuildInputs = [ perl ];
   buildInputs = [ perl xz.bin ]
     ++ optional interactive ncurses
     ++ optional doCheck procps; # for tests
diff --git a/pkgs/development/tools/misc/texinfo/6.3.nix b/pkgs/development/tools/misc/texinfo/6.3.nix
index 704611e315a3..65620a660ead 100644
--- a/pkgs/development/tools/misc/texinfo/6.3.nix
+++ b/pkgs/development/tools/misc/texinfo/6.3.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "0fpr9kdjjl6nj2pc50k2zr7134hvqz8bi8pfqa7131a9lpzz6v14";
   };
 
+  # TODO(@Ericson2314): Not sure whether Perl is actually needed at build-time.
+  nativeBuildInputs = [ perl ];
   buildInputs = [ perl xz ]
     ++ optionals stdenv.isSunOS [ libiconv gawk ]
     ++ optional interactive ncurses
