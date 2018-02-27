From: "Anders Sildnes" <andsild@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop-vim: init at 70c91d6d598f15b0311ae6779810e036133e72d2
Date: Tue, 27 Feb 2018 13:36:07 +0000
Message-ID: <35848.patch.f6073e5d9da6@nixpkgs.nixlore.dev>
In-Reply-To: <35848@nixpkgs.nixlore.dev>
References: <35848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35848/commits/f6073e5d9da6716bb52237bf64465724f49ee01f
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/htop-vim/default.nix  | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/misc/htop-vim/default.nix

diff --git a/pkgs/misc/htop-vim/default.nix b/pkgs/misc/htop-vim/default.nix
new file mode 100644
index 000000000000..61545d0aa5fc
--- /dev/null
+++ b/pkgs/misc/htop-vim/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, autoconf, automake, fetchFromGitHub, ncurses, pkgconfig }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "htop-vim";
+
+  src = fetchFromGitHub {
+    owner = "KoffeinFlummi";
+    repo = "htop-vim";
+    sha256 = "03mxh4zl1c6hf1sqvcmlzf48vzgp5nglfb80c38b99g9dqiphqyf";
+    rev = "70c91d6d598f15b0311ae6779810e036133e72d2";
+  };
+
+  buildPhase = ''
+    ./autogen.sh && ./configure --prefix=$out --program-suffix=-vim && make
+    '';
+
+  buildInputs = [ autoconf automake ncurses pkgconfig ];
+
+  installPhase = ''
+    make install 
+  '';
+
+  meta = {
+    homepage = https://github.com/KoffeinFlummi/htop-vim;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with maintainers; [ andsild ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ba3e8f29793..8896bc95d97f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2824,6 +2824,8 @@ with pkgs;
 
   hping = callPackage ../tools/networking/hping { };
 
+  htop-vim = callPackage ../misc/htop-vim { };
+
   htpdate = callPackage ../tools/networking/htpdate { };
 
   http-prompt = callPackage ../tools/networking/http-prompt { };
