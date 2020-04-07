From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 18:31:31 +0000
Message-ID: <84555.c610550453@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#issuecomment-610550453
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thank you for implementing the fix. It does what needs to be done, but misses some of the libraries:
```
$ ls -1 /nix/store/jaq7jss0hmlglpsjb4w7bjgp9g7y5rpx-dia-unstable-2020-04-07/lib/dia/
libaadl_objects.dylib
libcairo_filter.so
libcgm_filter.so
libchronogram_objects.dylib
libcustom_lines_objects.dylib
libcustom_objects.dylib
libdb_objects.dylib
libdxf_filter.so
liber_objects.dylib
libflowchart_objects.dylib
libfs_objects.dylib
libgrafcet_objects.dylib
libhpgl_filter.so
libistar_objects.dylib
libjackson_objects.dylib
libkaos_objects.dylib
liblayout_filter.so
libmetapost_filter.so
libmisc_objects.dylib
libnetwork_objects.dylib
libpdf_filter.so
libpgf_filter.so
libpixbuf_filter.so
libpostscript_filter.so
libpstricks_filter.so
libpython_plugin.so
libsadt_objects.dylib
libshape_filter.so
libstandard_objects.dylib
libsvg_filter.so
libuml_objects.dylib
libvdx_filter.so
libwpg_filter.so
libxfig_filter.so
libxslt_filter.dylib
```
Regarding the rendering issues, I don't see much change. I've played with a window a bit more, I've noticed it blanks the window on resize, but depending on the size of the window three different things can happen. If the window is "smaller", it will render window as black (which macOS seems to screenshot as transparent color):

https://user-images.githubusercontent.com/245573/78705876-265d2c00-78dc-11ea-8881-73bc035e0d81.png

If it is "bigger" it actually renders the proper grey background and able to render most of the icons:

https://user-images.githubusercontent.com/245573/78705640-c8304900-78db-11ea-8d69-e84980b965d7.png

And, finally, excessively small windows will be black, but will turn to white garbled texture on mouse hover (see my first screenshot for example).

Most buts get redrawn on mouse hover, so this is almost usable.
