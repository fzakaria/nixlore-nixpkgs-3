From: "Sterling Stein" <scubed2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] VisualBoyAdvance: Revive 1.7.2, fix compiling and timing.
Date: Tue, 26 Jan 2016 07:09:27 +0000
Message-ID: <12620.patch.97fd1d1b3b4b@nixpkgs.nixlore.dev>
In-Reply-To: <12620@nixpkgs.nixlore.dev>
References: <12620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12620/commits/97fd1d1b3b4b9a13f74b8f6a363822c1d7cfaf5e
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/VisualBoyAdvance/default.nix    | 24 ++++++
 pkgs/misc/emulators/VisualBoyAdvance/fix.diff | 31 +++++++
 .../emulators/VisualBoyAdvance/libpng15.patch | 13 +++
 .../emulators/VisualBoyAdvance/timing.patch   | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 154 insertions(+)
 create mode 100644 pkgs/misc/emulators/VisualBoyAdvance/default.nix
 create mode 100644 pkgs/misc/emulators/VisualBoyAdvance/fix.diff
 create mode 100644 pkgs/misc/emulators/VisualBoyAdvance/libpng15.patch
 create mode 100644 pkgs/misc/emulators/VisualBoyAdvance/timing.patch

diff --git a/pkgs/misc/emulators/VisualBoyAdvance/default.nix b/pkgs/misc/emulators/VisualBoyAdvance/default.nix
new file mode 100644
index 000000000000..7578358d315d
--- /dev/null
+++ b/pkgs/misc/emulators/VisualBoyAdvance/default.nix
@@ -0,0 +1,24 @@
+{stdenv, fetchurl, zlib, libpng, SDL, nasm}:
+
+stdenv.mkDerivation {
+  name = "VisualBoyAdvance-1.7.2";
+  src = fetchurl {
+    url = mirror://sourceforge/vba/VisualBoyAdvance-src-1.7.2.tar.gz;
+    sha256 = "1dr9w5i296dyq2gbx7sijk6p375aqnwld2n6rwnbzm2g3a94y4gl";
+  };
+  patches = [ ./libpng15.patch ./fix.diff ./timing.patch ];
+  preConfigure = ''
+    # Fix errors with invalid conversion from 'const char*' to 'char*'
+    sed -i -e "s|char \* p = strrchr|const char * p = strrchr|g" src/GBA.cpp
+    sed -i -e "s|char \* p = strrchr|const char * p = strrchr|g;s|([*])(void [*],|(*)(gzFile,|" src/Util.cpp
+    sed -i -e "s|for[(]int i = 0; i < 16; i++[)] [{]|for(int z = 0; z < 16; z++) {|" src/sdl/debugger.cpp
+  '';
+  buildInputs = [ zlib libpng SDL ] ++ stdenv.lib.optional (stdenv.system == "i686-linux") nasm;
+
+  meta = {
+    description = "A Game Boy/Game Boy Color/Game Boy Advance Emulator";
+    license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = [ stdenv.lib.maintainers.sander ];
+    homepage = http://vba.ngemu.com;
+  };
+}
diff --git a/pkgs/misc/emulators/VisualBoyAdvance/fix.diff b/pkgs/misc/emulators/VisualBoyAdvance/fix.diff
new file mode 100644
index 000000000000..646db9c45e66
--- /dev/null
+++ b/pkgs/misc/emulators/VisualBoyAdvance/fix.diff
@@ -0,0 +1,31 @@
+diff -urN ../tmp-orig/visualboyadvance-1.7.2/src/sdl/debugger.cpp 
+./src/sdl/debugger.cpp
+--- ../tmp-orig/visualboyadvance-1.7.2/src/sdl/debugger.cpp     2004-05-13 
+16:13:14.000000000 +0200
++++ ./src/sdl/debugger.cpp      2005-03-21 21:57:06.000000000 +0100
+@@ -950,9 +950,9 @@
+ {
+   u32 address = 0;
+   if(mem >= (u32*)&workRAM[0] && mem <= (u32*)&workRAM[0x3ffff])
+-    address = 0x2000000 + ((u32)mem - (u32)&workRAM[0]);
++    address = 0x2000000 + ((unsigned long)mem - (unsigned long)&workRAM[0]);
+   else
+-    address = 0x3000000 + ((u32)mem - (u32)&internalRAM[0]);
++    address = 0x3000000 + ((unsigned long)mem - (unsigned long)&internalRAM[0]);
+ 
+   if(size == 2)
+     printf("Breakpoint (on write) address %08x old:%08x new:%08x\n", 
+diff -urN ../tmp-orig/visualboyadvance-1.7.2/src/prof/prof.cpp 
+./src/prof/prof.cpp
+--- ../tmp-orig/visualboyadvance-1.7.2/src/prof/prof.cpp        2004-05-13 
+16:31:58.000000000 +0200
++++ ./src/prof/prof.cpp 2005-03-21 21:56:27.000000000 +0100
+@@ -266,7 +266,7 @@
+     for (toindex=froms[fromindex]; toindex!=0; toindex=tos[toindex].link) {
+       if(profWrite8(fd, GMON_TAG_CG_ARC) ||
+          profWrite32(fd, (u32)frompc) ||
+-         profWrite32(fd, (u32)tos[toindex].selfpc) ||
++         profWrite32(fd, (unsigned long)tos[toindex].selfpc) ||
+          profWrite32(fd, tos[toindex].count)) {
+         systemMessage(0, "mcount: arc");
+         fclose(fd);
diff --git a/pkgs/misc/emulators/VisualBoyAdvance/libpng15.patch b/pkgs/misc/emulators/VisualBoyAdvance/libpng15.patch
new file mode 100644
index 000000000000..b6f8872ce2bb
--- /dev/null
+++ b/pkgs/misc/emulators/VisualBoyAdvance/libpng15.patch
@@ -0,0 +1,13 @@
+From Gentoo. Fixes compilation with libpng-1.5
+
+--- a/src/Util.cpp
++++ b/src/Util.cpp
+@@ -79,7 +79,7 @@
+     return false;
+   }
+ 
+-  if(setjmp(png_ptr->jmpbuf)) {
++  if(setjmp(png_jmpbuf(png_ptr))) {
+     png_destroy_write_struct(&png_ptr,NULL);
+     fclose(fp);
+     return false;
diff --git a/pkgs/misc/emulators/VisualBoyAdvance/timing.patch b/pkgs/misc/emulators/VisualBoyAdvance/timing.patch
new file mode 100644
index 000000000000..736b60e07325
--- /dev/null
+++ b/pkgs/misc/emulators/VisualBoyAdvance/timing.patch
@@ -0,0 +1,84 @@
+Throttle every frame and
+use reference time to make frame rate more accurate.
+
+--- a/src/sdl/SDL.cpp
++++ b/src/sdl/SDL.cpp
+@@ -212,7 +212,8 @@
+ int renderedFrames = 0;
+ 
+ int throttle = 0;
+-u32 throttleLastTime = 0;
++u32 throttleRefTime = 0;
++int throttleIndex = 0;
+ u32 autoFrameSkipLastTime = 0;
+ 
+ int showSpeed = 1;
+@@ -2551,7 +2552,7 @@
+   if(!soundOffFlag)
+     soundInit();
+ 
+-  autoFrameSkipLastTime = throttleLastTime = systemGetClock();
++  autoFrameSkipLastTime = throttleRefTime = systemGetClock();
+   
+   SDL_WM_SetCaption("VisualBoyAdvance", NULL);
+ 
+@@ -2826,17 +2827,13 @@
+ 
+ void systemFrame()
+ {
+-}
+-
+-void system10Frames(int rate)
+-{
+   u32 time = systemGetClock();  
+   if(!wasPaused && autoFrameSkip && !throttle) {
+     u32 diff = time - autoFrameSkipLastTime;
+     int speed = 100;
+ 
+     if(diff)
+-      speed = (1000000/rate)/diff;
++      speed = (1000000/60)/diff;
+     
+     if(speed >= 98) {
+       frameskipadjust++;
+@@ -2861,17 +2858,34 @@
+   }
+   if(!wasPaused && throttle) {
+     if(!speedup) {
+-      u32 diff = time - throttleLastTime;
+-      
+-      int target = (1000000/(rate*throttle));
+-      int d = (target - diff);
+-      
++      u32 diff = time - throttleRefTime;
++      int target = throttleIndex*(1000*100)/(60*throttle);
++      throttleIndex++;
++
++      int d = target - diff;
+       if(d > 0) {
+         SDL_Delay(d);
++        if (throttleIndex > 999) {
++          throttleIndex = 0;
++          throttleRefTime = systemGetClock();
++        }
++      } else {
++        int target = (throttleIndex+3)*(1000*100)/(60*throttle);
++        int d = target - diff;
++        if(d < 0) {
++          // Have fallen more than 4 frames behind.  Give up.
++          throttleIndex = 0;
++          throttleRefTime = systemGetClock();
++        }
+       }
+     }
+-    throttleLastTime = systemGetClock();
+   }
++}
++
++void system10Frames(int rate)
++{
++  u32 time = systemGetClock();  
++
+   if(rewindMemory) {
+     if(++rewindCounter >= rewindTimer) {
+       rewindSaveNeeded = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a14986b6b311..f3c640709af6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15707,6 +15707,8 @@ let
   vips = callPackage ../tools/graphics/vips { };
   nip2 = callPackage ../tools/graphics/nip2 { };
 
+  VisualBoyAdvance = callPackage ../misc/emulators/VisualBoyAdvance { };
+
   wavegain = callPackage ../applications/audio/wavegain { };
 
   wcalc = callPackage ../applications/misc/wcalc { };
