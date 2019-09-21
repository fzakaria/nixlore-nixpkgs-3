From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 03:51:31 +0000
Message-ID: <69182.c533764724@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#issuecomment-533764724
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's the diff between the `.pc` files with meson
```diff
--- /nix/store/ljvlm1b2fyqci1kli0ljbfmr2mizs97m-libwacom-0.33/lib/pkgconfig/libwacom.pc	1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/m5izrmjgx82b60i8a9sfmfb1lhki84ga-libwacom-1.1-dev/lib/pkgconfig/libwacom.pc	1969-12-31 19:00:01.000000000 -0500
@@ -1,11 +1,9 @@
-prefix=/nix/store/ljvlm1b2fyqci1kli0ljbfmr2mizs97m-libwacom-0.33
-exec_prefix=${prefix}
-libdir=${exec_prefix}/lib
-includedir=${prefix}/include
+prefix=/nix/store/i75ix7wz0p0sk0948sfkax74vpkpxh10-libwacom-1.1
+libdir=${prefix}/lib
+includedir=/nix/store/m5izrmjgx82b60i8a9sfmfb1lhki84ga-libwacom-1.1-dev/include
 
-Name: libwacom
+Name: Libwacom
 Description: Wacom model feature query library
-Version: 0.33
-Requires.private: glib-2.0
-Cflags: -I${includedir}/libwacom-1.0
+Version: 1.1
 Libs: -L${libdir} -lwacom
+Cflags: -I${includedir}/libwacom-1.0
```

No use of `Requires.private`?
