From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpad: 2016-03-28 -> 2017-11-13, resolve glibc 2.26 compat
Date: Thu, 16 Nov 2017 17:44:10 +0000
Message-ID: <31748.patch.d8c797997593@nixpkgs.nixlore.dev>
In-Reply-To: <31748@nixpkgs.nixlore.dev>
References: <31748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31748/commits/d8c797997593111532ba744cc840a491b8b7e523
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/breakpad/default.nix            | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/breakpad/default.nix b/pkgs/development/libraries/breakpad/default.nix
index 7f3117fac424..7b6a2d1f45cc 100644
--- a/pkgs/development/libraries/breakpad/default.nix
+++ b/pkgs/development/libraries/breakpad/default.nix
@@ -1,28 +1,26 @@
-{ stdenv, fetchgit }:
+{ stdenv, fetchgit, autoreconfHook }:
 
-stdenv.mkDerivation {
-  name = "breakpad-2016-03-28";
+stdenv.mkDerivation rec {
+  name = "breakpad-2017-11-13";
   
   src = fetchgit {
     url = "https://chromium.googlesource.com/breakpad/breakpad";
-    rev = "512cac3a1b69721ab727f3079f4d29e4580467b1";
-    sha256 = "1ksilbdpi1krycxkidqd1dlly95qf7air3zy8h5zfnagrlkz7zzx";
+    rev = "70914b2d380d893364ad0110b8af18ba1ed5aaa3";
+    sha256 = "1k6wgggs6i6mzf0la5a0gqxyazl604jq1r4zikqk5rqwsn8srjk1";
   };
 
-  breakpad_lss = fetchgit {
+  linux-syscall-support = fetchgit {
     url = "https://chromium.googlesource.com/linux-syscall-support";
-    rev = "08056836f2b4a5747daff75435d10d649bed22f6";
-    sha256 = "1ryshs2nyxwa0kn3rlbnd5b3fhna9vqm560yviddcfgdm2jyg0hz";
+    rev = "e6527b0cd469e3ff5764785dadcb39bf7d787154";
+    sha256 = "09d1zw86jnbpqqxcfw6k4d37lv351v6haljxcsx20334ay4l7lml";
   };
 
   enableParallelBuilding = true;
 
-  prePatch = ''
-    cp -r $breakpad_lss src/third_party/lss
-    chmod +w -R src/third_party/lss
-  '';
+  nativeBuildInputs = [ autoreconfHook ];
+  preConfigure = "ln -s ${linux-syscall-support} src/third_party/lss";
 
-  meta = {
-    platforms = stdenv.lib.platforms.unix;
+  meta = with stdenv.lib; {
+    platforms = platforms.unix;
   };
 }
