From: "Nick Novitski" <code@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsboat: init at 2.10.1
Date: Sat, 18 Nov 2017 21:36:19 +0000
Message-ID: <31802.patch.ff3dcbbd78e4@nixpkgs.nixlore.dev>
In-Reply-To: <31802@nixpkgs.nixlore.dev>
References: <31802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31802/commits/ff3dcbbd78e4c984947d65cdfe6712fe48a40524
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on newsbeuter package.
---
 .../feedreaders/newsboat/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/newsboat/default.nix

diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
new file mode 100644
index 000000000000..7f2ed519051e
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/newsboat/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchzip, asciidoc, sqlite, curl, pkgconfig, libxml2, stfl
+, json-c-0-11 , ncurses , gettext, libiconv, makeWrapper, perl, fetchpatch }:
+
+stdenv.mkDerivation rec {
+  name = "newsboat-${version}";
+  version = "2.10.1";
+
+  src = fetchzip {
+    url = "https://newsboat.org/releases/${version}/${name}.tar.xz";
+    sha256 = "019bm8j9vbpj39vs6xhrj34cd9ipjyqpwkl5psaks2w6g7wzyp1p";
+  };
+
+  buildInputs
+    # use gettext instead of libintlOrEmpty so we have access to the msgfmt
+    # command
+    = [ asciidoc sqlite curl pkgconfig libxml2
+      stfl json-c-0-11 ncurses gettext perl libiconv ]
+      ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;
+
+  postPatch = ''
+    substituteInPlace config.sh \
+      --replace "ncurses5.4" "ncurses"
+    substituteInPlace ./Makefile \
+      --replace "a2x" "${asciidoc}/bin/a2x --no-xmllint"
+  '';
+
+  installFlags = [ "prefix=$(out)" ];
+
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    cp -r $src/contrib $out
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "${stfl}/lib"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage    = http://www.newsboat.org;
+    description = "An open-source RSS/Atom feed reader for text terminals";
+    maintainers = with maintainers; [ nicknovitski ];
+    license     = licenses.mit;
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f70aa42f25ef..4be19314399e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3555,6 +3555,8 @@ with pkgs;
 
   newsbeuter = callPackage ../applications/networking/feedreaders/newsbeuter { };
 
+  newsboat = callPackage ../applications/networking/feedreaders/newsboat { };
+
   nextcloud = callPackage ../servers/nextcloud { };
 
   nextcloud-client = libsForQt56.callPackage ../applications/networking/nextcloud-client { };
