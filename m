From: "Alexey Muranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix missing code line
Date: Sun, 05 Mar 2017 16:56:21 +0000
Message-ID: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
In-Reply-To: <23535@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535/commits/7132f8474b1047a744ad9c274d58a36807b5e323
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
index 989a4cb6ced8..d46a85bd62d4 100644
--- a/doc/languages-frameworks/python.md
+++ b/doc/languages-frameworks/python.md
@@ -303,9 +303,9 @@ and `CFLAGS`.
     # Tests cannot import pyfftw. pyfftw works fine though.
     doCheck = false;
 
-    # FIXME!
-    LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
-    CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
+    preConfigure = ''
+      LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
+      CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
     '';
 
     meta = {
