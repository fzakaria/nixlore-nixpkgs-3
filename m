From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sun, 16 Oct 2016 02:34:30 +0000
Message-ID: <18729.c254023488@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254023488
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` diff
diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
index d30ea6e..e4ff5fa 100644
--- a/pkgs/development/libraries/libgeotiff/default.nix
+++ b/pkgs/development/libraries/libgeotiff/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation {
     sha256 = "0z2yx77pm0zs81hc0b4lwzdd5s0rxcbylnscgq80b649src1fyzj";
   };

+  patches = stdenv.lib.optionals stdenv.isDarwin [ ./dylib_install_name.patch ];
+
   buildInputs = [ libtiff ];

   hardeningDisable = [ "format" ];
diff --git a/pkgs/development/libraries/libgeotiff/dylib_install_name.patch b/pkgs/development/libraries/libgeotiff/dylib_install_name.patch
new file mode 100644
index 0000000..bd4ae9c
--- /dev/null
+++ b/pkgs/development/libraries/libgeotiff/dylib_install_name.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.in b/Makefile.in
+index 99a6ba1..b7377de 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -101,7 +101,7 @@ libgeotiff.a: ${OBJS}
+   ${RANLIB} libgeotiff.a
+ 
+ $(GEOTIFF_SO): ${OBJS}
+-  ${LD_SHARED} ${OBJS} ${LIBS} -o $(GEOTIFF_SO)
++  ${LD_SHARED} ${OBJS} ${LIBS} -install_name $(DESTDIR)${libdir}/$(GEOTIFF_SO) -o $(GEOTIFF_SO)
+   rm -f libgeotiff.$(SO_EXT)
+   ${LN} $(GEOTIFF_SO) libgeotiff.$(SO_EXT)
+ 
```
