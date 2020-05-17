From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmemusage: init at 0.2
Date: Sun, 17 May 2020 08:12:46 +0000
Message-ID: <88008.patch.b69f77d85c66@nixpkgs.nixlore.dev>
In-Reply-To: <88008@nixpkgs.nixlore.dev>
References: <88008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88008/commits/b69f77d85c66d47dd2e96c20c1fc53a1bf6b41f9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gmemusage/debian.patch | 133 +++++++++++++++++++++++
 pkgs/tools/system/gmemusage/default.nix  |  40 +++++++
 pkgs/top-level/all-packages.nix          |   2 +
 3 files changed, 175 insertions(+)
 create mode 100644 pkgs/tools/system/gmemusage/debian.patch
 create mode 100644 pkgs/tools/system/gmemusage/default.nix

diff --git a/pkgs/tools/system/gmemusage/debian.patch b/pkgs/tools/system/gmemusage/debian.patch
new file mode 100644
index 000000000000..52cb2121e356
--- /dev/null
+++ b/pkgs/tools/system/gmemusage/debian.patch
@@ -0,0 +1,133 @@
+0.2-11 debian patch
+--- Makefile.orig	2020-05-17 10:38:59.515558290 +0300
++++ ./Makefile	2020-05-17 10:39:26.270914143 +0300
+@@ -19,15 +19,12 @@ SAVE_XSERVER_MEMORY = -DSAVE_XSERVER_MEM
+ # Change these variables as necessary
+ #
+ CC = gcc
+-OPTIM = -O2	# change to -g for debugging
+ LIBX11DIR = -L /usr/X11R6/lib
+ PREFIX = /usr/local
+ #
+ # You shouldn't need to modify anything below this line
+ #
+ OPTIONS = $(BELL_ON_UNKNOWN_KEYPRESS) $(USE_PASTELS) $(SAVE_XSERVER_MEMORY)
+-CFLAGS = $(OPTIM) -Wall $(OPTIONS)
+-LDFLAGS = $(OPTIM)
+ LIBX11 = $(LIBX11DIR) -lX11
+ LIBS = $(LIBX11)
+ BINDIR = $(PREFIX)/bin
+@@ -50,7 +47,7 @@ proctest:	proctest.o hash.o
+ 	$(CC) $(LDFLAGS) -o $@ proctest.o hash.o
+ 
+ proctest.o:	proc.c common.h
+-	$(CC) $(CFLAGS) -DDEBUG -o proctest.o -c proc.c
++	$(CC) $(CFLAGS) $(OPTIONS) -DDEBUG -o proctest.o -c proc.c
+ 
+ install:	gmemusage
+ 	install -m 0755 -o bin -g bin gmemusage $(BINDIR)/gmemusage
+--- gmemusage.c.orig	2020-05-17 10:38:57.092525431 +0300
++++ ./gmemusage.c	2020-05-17 10:39:20.103833211 +0300
+@@ -40,6 +40,9 @@
+ 
+ #define TOO_SMALL	0
+ #define	BIG_ENOUGH	1
++
++#define name_length 64
++
+ /*
+  * I hate these file-wide variables, but since draw_window is going to be
+  * called from a signal, we can't pass it any args.
+@@ -108,9 +111,10 @@ void main ( int argc , char **argv )
+       border_width = 4 ,
+       display_width ,
+       display_height ;
+-   char
+-      *window_name = "gmemusage" ,
+-      *icon_name = "gmemusage" ;
++   char 
++     window_name [name_length];
++   char 
++     * window_name_list [1];
+    Pixmap
+       icon_pixmap ;
+    XSizeHints
+@@ -141,6 +145,11 @@ void main ( int argc , char **argv )
+    {
+       strcpy ( progname , argv [0] ) ;
+    }
++
++   strcpy(window_name, "gmemusage: ");
++   gethostname (&window_name[11], name_length - 11); 
++   window_name_list[0] = window_name;
++
+ /*
+  * Allocate necessaru X structures for later use. Apparently this needs to
+  * be done before any other X stuff.
+@@ -228,13 +237,14 @@ void main ( int argc , char **argv )
+    size_hints -> flags = PPosition | PSize | PMinSize ;
+    size_hints -> min_width = default_width ;
+    size_hints -> min_height = default_height ;
+-   if ( XStringListToTextProperty (&window_name , 1 , &windowName ) == 0 )
++   
++   if ( XStringListToTextProperty ( window_name_list , 1 , &windowName ) == 0 )
+    {
+       fprintf ( stderr , "%s: struct allocation for windowName failed\n" ,
+ 		progname ) ;
+       exit ( 1 ) ;
+    }
+-   if ( XStringListToTextProperty ( &icon_name , 1 , &iconName ) == 0 )
++   if ( XStringListToTextProperty ( window_name_list , 1 , &iconName ) == 0 )
+    {
+       fprintf ( stderr , "%s: struct allocation for iconName failed\n" ,
+ 		progname ) ;
+@@ -752,7 +762,7 @@ getGCs ( Window win , Colormap cmap )
+    valuemask |= GCPlaneMask;
+    values.plane_mask = AllPlanes;
+    blackGC = XCreateGC ( display , win , valuemask , &values ) ;
+-   XSetForeground ( display , blackGC , BlackPixel ( display , screen_num ) ) ;
++   XSetForeground ( display , blackGC , Background . pixel ) ;
+    return ;
+ }
+ #if 0
+--- proc.c.orig	2020-05-17 10:38:53.761480090 +0300
++++ ./proc.c	2020-05-17 10:39:20.104833224 +0300
+@@ -23,6 +23,9 @@ int
+ /*
+  * Set values for various memory usages
+  */
++#define MemTotalLine   "MemTotal:"
++#define        MemFreeLine     "MemFree:"
++#define        BuffersLine     "Buffers:"
+ static void
+ SetMemInfo ( void )
+ {
+@@ -63,12 +66,28 @@ SetMemInfo ( void )
+    {
+       if ( !strncmp ( buf , MemLine , MemLineLen ) )
+       {
++	 /* Linux 2.4 (and earlier?) */
+ 	 /* Mem: total used free shared buffers cached */
+ 	 sscanf ( buf , "%*s %d %*d %d %*d %d" , &totalmem , &freemem ,
+ 		  &buffermem ) ;
+ 	 break ;
++	 
++       /* Linux 2.6 (and later?) */
++       } else if (!strncmp(buf, MemTotalLine, strlen(MemTotalLine))) {
++	      sscanf(buf, "%*s %d", &totalmem);
++       } else if (!strncmp(buf, MemFreeLine, strlen(MemFreeLine))) {
++	      sscanf(buf, "%*s %d", &freemem);
++       } else if (!strncmp(buf, BuffersLine, strlen(BuffersLine))) {
++	      sscanf(buf, "%*s %d", &buffermem);
+       }
+    }
++   
++   if (!totalmem) {
++	 fprintf(stderr, "Fatal error reading /proc/meminfo\n");
++	 exit(1);
++   }
++   
++   sysmem /= 1024 ;
+    sysmem /= 1024 ;
+    totalmem /= 1024 ;
+    freemem /= 1024 ;
diff --git a/pkgs/tools/system/gmemusage/default.nix b/pkgs/tools/system/gmemusage/default.nix
new file mode 100644
index 000000000000..e772819fb6d7
--- /dev/null
+++ b/pkgs/tools/system/gmemusage/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "gmemusage";
+  version = "0.2";
+
+  src = fetchurl {
+    url = "http://ftp.vim.org/ibiblio/system/status/gmemusage-${version}.tar.gz";
+    sha256 = "1iv80kr469gqa64837mkrsdfy0ppmrpw1dgbfvgbgigkm948y30x";
+  };
+
+  buildInputs = with xorg; [
+    libX11
+  ];
+
+  preBuild = ''
+    substituteInPlace Makefile \
+      --replace "-o bin -g bin" ""
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/man/man1
+  '';
+
+  patches = [
+    ./debian.patch
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Graphically display memory used by running processes";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e87f34a02842..8fd9fdbf84da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3733,6 +3733,8 @@ in
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav;
   };
 
+  gmemusage = callPackage ../tools/system/gmemusage { };
+
   gmvault = callPackage ../tools/networking/gmvault { };
 
   gnash = callPackage ../misc/gnash { };
