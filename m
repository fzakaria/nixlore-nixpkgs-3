From: "eri451" <eri@c3d2.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] profanity: 0.5.1 -> 0.6.0
Date: Sat, 20 Apr 2019 19:54:55 +0000
Message-ID: <59931.patch.1f8b3ca85d10@nixpkgs.nixlore.dev>
In-Reply-To: <59931@nixpkgs.nixlore.dev>
References: <59931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59931/commits/1f8b3ca85d10a33f7e4043663d058049e2c76a91
X-GitHub-Login: eri451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/profanity/default.nix          |  8 ++++----
 .../profanity/patches/packages-osx.patch              | 11 -----------
 2 files changed, 4 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index e131e4c7a3ca..445a30326798 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -20,16 +20,16 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "profanity-${version}";
-  version = "0.5.1";
+  version = "0.6.0.rc1";
 
   src = fetchFromGitHub {
     owner = "boothj5";
     repo = "profanity";
     rev = "${version}";
-    sha256 = "1ppr02wivhlrqr62r901clnycna8zpn6kr7n5rw8y3zfw21ny17z";
+    sha256 = "0f5kfzy22wzyj7rnd2nbj93q96ga87b53wlg8lfg83qdphx1ymz9";
   };
 
-  patches = [ ./patches/packages-osx.patch ./patches/undefined-macros.patch ];
+  patches = [ ./patches/undefined-macros.patch ];
 
   enableParallelBuilding = true;
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
       Profanity is a console based XMPP client written in C using ncurses and
       libstrophe, inspired by Irssi.
     '';
-    homepage = http://profanity.im/;
+    homepage = http://www.profanity.im/;
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     maintainers = [ maintainers.devhell ];
diff --git a/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch b/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
deleted file mode 100644
index 77bfc5e78bd0..000000000000
--- a/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 1e55b1cc..0832a387 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -22,7 +22,6 @@ AC_CANONICAL_HOST
- PLATFORM="unknown"
- AS_CASE([$host_os],
-     [freebsd*], [PLATFORM="freebsd"],
--    [darwin*], [PLATFORM="osx"],
-     [cygwin], [PLATFORM="cygwin"],
-     [PLATFORM="nix"])
