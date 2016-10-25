From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clementine crashes on startup
Date: Tue, 25 Oct 2016 07:29:03 +0000
Message-ID: <19850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19850
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clementine crashes immediately when started:

<pre>
*** Error in `/nix/store/db6fdkdgnsgbd1nljrxx8inr55rnkrb4-clementine-free-1.2.3/bin/clementine': malloc(): memory corruption: 0x00007f4d60009ba0 ***
======= Backtrace: =========
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(+0x70aa6)[0x7f4da1a5eaa6]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(+0x76d96)[0x7f4da1a64d96]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(+0x78d19)[0x7f4da1a66d19]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(+0x7957a)[0x7f4da1a6757a]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(+0x7af7f)[0x7f4da1a68f7f]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(posix_memalign+0x3f)[0x7f4da1a6abff]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libglib-2.0.so.0(+0x656f6)[0x7f4da78406f6]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libglib-2.0.so.0(g_slice_alloc+0x673)[0x7f4da7841423]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libglib-2.0.so.0(g_slice_alloc0+0xe)[0x7f4da784148e]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(g_type_create_instance+0x172)[0x7f4da7b1cd72]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(+0x14deb)[0x7f4da7afedeb]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7f4da7b006f1]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0x104)[0x7f4da7b00fb4]
/nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0x90fa)[0x7f4d70edf0fa]
/nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0xcfe0)[0x7f4d70ee2fe0]
/nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so(+0xde5b)[0x7f4d70ee3e5b]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(+0x155ba)[0x7f4da7aff5ba]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_newv+0xd1)[0x7f4da7b006f1]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgobject-2.0.so.0(g_object_new+0x104)[0x7f4da7b00fb4]
/nix/store/yajmbap6vxswshfsycpxq21688rjg8rj-glib-2.48.2/lib/libgio-2.0.so.0(g_volume_monitor_get+0x7c)[0x7f4da841faac]
/nix/store/db6fdkdgnsgbd1nljrxx8inr55rnkrb4-clementine-free-1.2.3/bin/clementine(_ZN9GioLister4InitEv+0x12)[0x9c1372]
/nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtCore.so.4(_ZN11QMetaObject8activateEP7QObjectPKS_iPPv+0x4d0)[0x7f4daa1e92f0]
/nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtCore.so.4(+0x888b5)[0x7f4daa0c58b5]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libpthread.so.0(+0x71f4)[0x7f4da7d431f4]
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6(clone+0x5f)[0x7f4da1ad612f]
======= Memory map: ========
00400000-013e4000 r-xp 00000000 fe:01 5551539                            /nix/store/db6fdkdgnsgbd1nljrxx8inr55rnkrb4-clementine-free-1.2.3/bin/clementine
015e3000-01620000 r--p 00fe3000 fe:01 5551539                            /nix/store/db6fdkdgnsgbd1nljrxx8inr55rnkrb4-clementine-free-1.2.3/bin/clementine
01620000-01622000 rw-p 01020000 fe:01 5551539                            /nix/store/db6fdkdgnsgbd1nljrxx8inr55rnkrb4-clementine-free-1.2.3/bin/clementine
01622000-0164c000 rw-p 00000000 00:00 0
02411000-02b81000 rw-p 00000000 00:00 0                                  [heap]
7f4d40000000-7f4d40021000 rw-p 00000000 00:00 0
7f4d40021000-7f4d44000000 ---p 00000000 00:00 0
7f4d48000000-7f4d48021000 rw-p 00000000 00:00 0
7f4d48021000-7f4d4c000000 ---p 00000000 00:00 0
7f4d4c000000-7f4d4c022000 rw-p 00000000 00:00 0
7f4d4c022000-7f4d50000000 ---p 00000000 00:00 0
7f4d50000000-7f4d50021000 rw-p 00000000 00:00 0
7f4d50021000-7f4d54000000 ---p 00000000 00:00 0
7f4d567fd000-7f4d567fe000 ---p 00000000 00:00 0
7f4d567fe000-7f4d56ffe000 rw-p 00000000 00:00 0
7f4d56ffe000-7f4d56fff000 ---p 00000000 00:00 0
7f4d56fff000-7f4d577ff000 rw-p 00000000 00:00 0
7f4d577ff000-7f4d57800000 ---p 00000000 00:00 0
7f4d57800000-7f4d58000000 rw-p 00000000 00:00 0
7f4d58000000-7f4d5802f000 rw-p 00000000 00:00 0
7f4d5802f000-7f4d5c000000 ---p 00000000 00:00 0
7f4d5c000000-7f4d5c021000 rw-p 00000000 00:00 0
7f4d5c021000-7f4d60000000 ---p 00000000 00:00 0
7f4d60000000-7f4d60034000 rw-p 00000000 00:00 0
7f4d60034000-7f4d64000000 ---p 00000000 00:00 0
7f4d64000000-7f4d64021000 rw-p 00000000 00:00 0
7f4d64021000-7f4d68000000 ---p 00000000 00:00 0
7f4d68000000-7f4d68021000 rw-p 00000000 00:00 0
7f4d68021000-7f4d6c000000 ---p 00000000 00:00 0
7f4d6c000000-7f4d6c021000 rw-p 00000000 00:00 0
7f4d6c021000-7f4d70000000 ---p 00000000 00:00 0
7f4d70423000-7f4d70466000 r-xp 00000000 fe:01 5044346                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqconnmanbearer.so
7f4d70466000-7f4d70665000 ---p 00043000 fe:01 5044346                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqconnmanbearer.so
7f4d70665000-7f4d70667000 r--p 00042000 fe:01 5044346                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqconnmanbearer.so
7f4d70667000-7f4d70668000 rw-p 00044000 fe:01 5044346                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqconnmanbearer.so
7f4d70ca3000-7f4d70cd4000 r-xp 00000000 fe:01 5044348                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqnmbearer.so
7f4d70cd4000-7f4d70ed3000 ---p 00031000 fe:01 5044348                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqnmbearer.so
7f4d70ed3000-7f4d70ed5000 r--p 00030000 fe:01 5044348                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqnmbearer.so
7f4d70ed5000-7f4d70ed6000 rw-p 00032000 fe:01 5044348                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqnmbearer.so
7f4d70ed6000-7f4d70eef000 r-xp 00000000 fe:01 4320572                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7f4d70eef000-7f4d710ef000 ---p 00019000 fe:01 4320572                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7f4d710ef000-7f4d710f2000 r--p 00019000 fe:01 4320572                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7f4d710f2000-7f4d710f3000 rw-p 0001c000 fe:01 4320572                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgioremote-volume-monitor.so
7f4d710f3000-7f4d71102000 r-xp 00000000 fe:01 5044347                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqgenericbearer.so
7f4d71102000-7f4d71302000 ---p 0000f000 fe:01 5044347                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqgenericbearer.so
7f4d71302000-7f4d71303000 r--p 0000f000 fe:01 5044347                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqgenericbearer.so
7f4d71303000-7f4d71304000 rw-p 00010000 fe:01 5044347                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/bearer/libqgenericbearer.so
7f4d71304000-7f4d71306000 r-xp 00000000 fe:01 2342648                    /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libutil-2.24.so
7f4d71306000-7f4d71505000 ---p 00002000 fe:01 2342648                    /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libutil-2.24.so
7f4d71505000-7f4d71506000 r--p 00001000 fe:01 2342648                    /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libutil-2.24.so
7f4d71506000-7f4d71507000 rw-p 00002000 fe:01 2342648                    /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libutil-2.24.so
7f4d71507000-7f4d71545000 r-xp 00000000 fe:01 5979795                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libblkid.so.1.1.0
7f4d71545000-7f4d71744000 ---p 0003e000 fe:01 5979795                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libblkid.so.1.1.0
7f4d71744000-7f4d71748000 r--p 0003d000 fe:01 5979795                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libblkid.so.1.1.0
7f4d71748000-7f4d71749000 rw-p 00041000 fe:01 5979795                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libblkid.so.1.1.0
7f4d71749000-7f4d7174a000 rw-p 00000000 00:00 0
7f4d7174a000-7f4d7174b000 ---p 00000000 00:00 0
7f4d7174b000-7f4d71f4b000 rw-p 00000000 00:00 0
7f4d72143000-7f4d7218a000 r-xp 00000000 fe:01 5979903                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libmount.so.1.1.0
7f4d7218a000-7f4d72389000 ---p 00047000 fe:01 5979903                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libmount.so.1.1.0
7f4d72389000-7f4d7238b000 r--p 00046000 fe:01 5979903                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libmount.so.1.1.0
7f4d7238b000-7f4d7238c000 rw-p 00048000 fe:01 5979903                    /nix/store/1dyxjvsdnq15sc2ikfibfffvf4l6lq3c-util-linux-2.28.1/lib/libmount.so.1.1.0
7f4d7238c000-7f4d7238d000 rw-p 00000000 00:00 0
7f4d7238d000-7f4d723c4000 r-xp 00000000 fe:01 5076727                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7f4d723c4000-7f4d725c3000 ---p 00037000 fe:01 5076727                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7f4d725c3000-7f4d725c9000 r--p 00036000 fe:01 5076727                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7f4d725c9000-7f4d725ca000 rw-p 0003c000 fe:01 5076727                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gvfs/libgvfscommon.so
7f4d725ca000-7f4d725fa000 r-xp 00000000 fe:01 4320574                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7f4d725fa000-7f4d727fa000 ---p 00030000 fe:01 4320574                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7f4d727fa000-7f4d727fc000 r--p 00030000 fe:01 4320574                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7f4d727fc000-7f4d727fd000 rw-p 00032000 fe:01 4320574                    /nix/store/awb4za01imr0sgxylq319ycpmzhq357w-gvfs-1.30.1/lib/gio/modules/libgvfsdbus.so
7f4d727fd000-7f4d727fe000 ---p 00000000 00:00 0
7f4d727fe000-7f4d72ffe000 rw-p 00000000 00:00 0
7f4d72ffe000-7f4d72fff000 ---p 00000000 00:00 0
7f4d72fff000-7f4d737ff000 rw-p 00000000 00:00 0
7f4d737ff000-7f4d73800000 ---p 00000000 00:00 0
7f4d73800000-7f4d74000000 rw-p 00000000 00:00 0
7f4d74000000-7f4d742ad000 rw-p 00000000 00:00 0
7f4d742ad000-7f4d78000000 ---p 00000000 00:00 0
7f4d78000000-7f4d78055000 rw-p 00000000 00:00 0
7f4d78055000-7f4d7c000000 ---p 00000000 00:00 0
7f4d7c000000-7f4d7c021000 rw-p 00000000 00:00 0
7f4d7c021000-7f4d80000000 ---p 00000000 00:00 0
7f4d801cf000-7f4d801da000 r-xp 00000000 fe:01 5076539                    /nix/store/qb916cphqdz12j2dspc0clpkm3blk08r-dconf-0.24.0/lib/gio/modules/libdconfsettings.so
7f4d801da000-7f4d803da000 ---p 0000b000 fe:01 5076539                    /nix/store/qb916cphqdz12j2dspc0clpkm3blk08r-dconf-0.24.0/lib/gio/modules/libdconfsettings.so
7f4d803da000-7f4d803db000 r--p 0000b000 fe:01 5076539                    /nix/store/qb916cphqdz12j2dspc0clpkm3blk08r-dconf-0.24.0/lib/gio/modules/libdconfsettings.so
7f4d803db000-7f4d803dc000 rw-p 0000c000 fe:01 5076539                    /nix/store/qb916cphqdz12j2dspc0clpkm3blk08r-dconf-0.24.0/lib/gio/modules/libdconfsettings.so
7f4d803dc000-7f4d803dd000 ---p 00000000 00:00 0
7f4d803dd000-7f4d80bdd000 rw-p 00000000 00:00 0
7f4d80bdd000-7f4d80bde000 ---p 00000000 00:00 0
7f4d80bde000-7f4d813de000 rw-p 00000000 00:00 0
7f4d813de000-7f4d813df000 ---p 00000000 00:00 0
7f4d813df000-7f4d81bdf000 rw-p 00000000 00:00 0
7f4d81bdf000-7f4d81c4f000 r-xp 00000000 fe:01 5046899                    /nix/store/hqyp1xgafs051kka3ym7p4pqm7pcfccz-libtiff-4.0.6/lib/libtiff.so.5.2.4
7f4d81c4f000-7f4d81e4f000 ---p 00070000 fe:01 5046899                    /nix/store/hqyp1xgafs051kka3ym7p4pqm7pcfccz-libtiff-4.0.6/lib/libtiff.so.5.2.4
7f4d81e4f000-7f4d81e50000 r--p 00070000 fe:01 5046899                    /nix/store/hqyp1xgafs051kka3ym7p4pqm7pcfccz-libtiff-4.0.6/lib/libtiff.so.5.2.4
7f4d81e50000-7f4d81e53000 rw-p 00071000 fe:01 5046899                    /nix/store/hqyp1xgafs051kka3ym7p4pqm7pcfccz-libtiff-4.0.6/lib/libtiff.so.5.2.4
7f4d81e53000-7f4d81e5a000 r-xp 00000000 fe:01 5549930                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtiff.so
7f4d81e5a000-7f4d82059000 ---p 00007000 fe:01 5549930                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtiff.so
7f4d82059000-7f4d8205a000 r--p 00006000 fe:01 5549930                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtiff.so
7f4d8205a000-7f4d8205b000 rw-p 00007000 fe:01 5549930                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtiff.so
7f4d8205b000-7f4d82060000 r-xp 00000000 fe:01 5549929                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtga.so
7f4d82060000-7f4d8225f000 ---p 00005000 fe:01 5549929                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtga.so
7f4d8225f000-7f4d82260000 r--p 00004000 fe:01 5549929                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtga.so
7f4d82260000-7f4d82261000 rw-p 00005000 fe:01 5549929                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqtga.so
7f4d82261000-7f4d822b8000 r-xp 00000000 fe:01 3672015                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtSvg.so.4.8.7
7f4d822b8000-7f4d824b8000 ---p 00057000 fe:01 3672015                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtSvg.so.4.8.7
7f4d824b8000-7f4d824bb000 r--p 00057000 fe:01 3672015                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtSvg.so.4.8.7
7f4d824bb000-7f4d824bc000 rw-p 0005a000 fe:01 3672015                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/libQtSvg.so.4.8.7
7f4d824bc000-7f4d824c1000 r-xp 00000000 fe:01 5549928                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqsvg.so
7f4d824c1000-7f4d826c1000 ---p 00005000 fe:01 5549928                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqsvg.so
7f4d826c1000-7f4d826c2000 r--p 00005000 fe:01 5549928                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqsvg.so
7f4d826c2000-7f4d826c3000 rw-p 00006000 fe:01 5549928                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqsvg.so
7f4d826c3000-7f4d82717000 r-xp 00000000 fe:01 4184505                    /nix/store/9ayimbrxsabjizb4dfr1x1fpxwab9v75-lcms2-2.7/lib/liblcms2.so.2.0.7
7f4d82717000-7f4d82916000 ---p 00054000 fe:01 4184505                    /nix/store/9ayimbrxsabjizb4dfr1x1fpxwab9v75-lcms2-2.7/lib/liblcms2.so.2.0.7
7f4d82916000-7f4d82918000 r--p 00053000 fe:01 4184505                    /nix/store/9ayimbrxsabjizb4dfr1x1fpxwab9v75-lcms2-2.7/lib/liblcms2.so.2.0.7
7f4d82918000-7f4d8291c000 rw-p 00055000 fe:01 4184505                    /nix/store/9ayimbrxsabjizb4dfr1x1fpxwab9v75-lcms2-2.7/lib/liblcms2.so.2.0.7
7f4d8291c000-7f4d8291d000 rw-p 00000000 00:00 0
7f4d8291d000-7f4d82989000 r-xp 00000000 fe:01 3549055                    /nix/store/snl0iq6hvhfrqlvd19alx0zw8ycjahbj-libmng-2.0.2/lib/libmng.so.2.0.2
7f4d82989000-7f4d82b88000 ---p 0006c000 fe:01 3549055                    /nix/store/snl0iq6hvhfrqlvd19alx0zw8ycjahbj-libmng-2.0.2/lib/libmng.so.2.0.2
7f4d82b88000-7f4d82b8c000 r--p 0006b000 fe:01 3549055                    /nix/store/snl0iq6hvhfrqlvd19alx0zw8ycjahbj-libmng-2.0.2/lib/libmng.so.2.0.2
7f4d82b8c000-7f4d82b8d000 rw-p 0006f000 fe:01 3549055                    /nix/store/snl0iq6hvhfrqlvd19alx0zw8ycjahbj-libmng-2.0.2/lib/libmng.so.2.0.2
7f4d82b8d000-7f4d82b93000 r-xp 00000000 fe:01 5549927                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqmng.so
7f4d82b93000-7f4d82d92000 ---p 00006000 fe:01 5549927                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqmng.so
7f4d82d92000-7f4d82d93000 r--p 00005000 fe:01 5549927                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqmng.so
7f4d82d93000-7f4d82d94000 rw-p 00006000 fe:01 5549927                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqmng.so
7f4d82d94000-7f4d82dfd000 r-xp 00000000 fe:01 5044989                    /nix/store/kdidblihz9h2nkj99s3413ll2bjgabyz-libjpeg-turbo-1.5.0/lib/libjpeg.so.62.2.0
7f4d82dfd000-7f4d82ffc000 ---p 00069000 fe:01 5044989                    /nix/store/kdidblihz9h2nkj99s3413ll2bjgabyz-libjpeg-turbo-1.5.0/lib/libjpeg.so.62.2.0
7f4d82ffc000-7f4d82ffd000 r--p 00068000 fe:01 5044989                    /nix/store/kdidblihz9h2nkj99s3413ll2bjgabyz-libjpeg-turbo-1.5.0/lib/libjpeg.so.62.2.0
7f4d82ffd000-7f4d82ffe000 rw-p 00069000 fe:01 5044989                    /nix/store/kdidblihz9h2nkj99s3413ll2bjgabyz-libjpeg-turbo-1.5.0/lib/libjpeg.so.62.2.0
7f4d82ffe000-7f4d82fff000 ---p 00000000 00:00 0
7f4d82fff000-7f4d837ff000 rw-p 00000000 00:00 0
7f4d837ff000-7f4d83800000 ---p 00000000 00:00 0
7f4d83800000-7f4d84000000 rw-p 00000000 00:00 0
7f4d84000000-7f4d84021000 rw-p 00000000 00:00 0
7f4d84021000-7f4d88000000 ---p 00000000 00:00 0
7f4d88000000-7f4d88021000 rw-p 00000000 00:00 0
7f4d88021000-7f4d8c000000 ---p 00000000 00:00 0
7f4d8c000000-7f4d8c075000 rw-p 00000000 00:00 0
7f4d8c075000-7f4d90000000 ---p 00000000 00:00 0
7f4d90012000-7f4d900bf000 r--p 00000000 fe:01 3870026                    /nix/store/if0nl2nj7p6clhsbvhgs34ik6d1cv3ha-dejavu-fonts-2.37/share/fonts/truetype/DejaVuSans-Bold.ttf
7f4d900bf000-7f4d9010d000 rw-p 00000000 00:00 0
7f4d9010d000-7f4d901c6000 r--p 00000000 fe:01 5652215                    /nix/store/pg9qwvk1q285mpikgsh721xzyd7phw4k-dejavu-fonts-2.37-minimal/share/fonts/truetype/DejaVuSans.ttf
7f4d901c6000-7f4d901cd000 r-xp 00000000 fe:01 5549926                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqjpeg.so
7f4d901cd000-7f4d903cd000 ---p 00007000 fe:01 5549926                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqjpeg.so
7f4d903cd000-7f4d903ce000 r--p 00007000 fe:01 5549926                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqjpeg.so
7f4d903ce000-7f4d903cf000 rw-p 00008000 fe:01 5549926                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqjpeg.so
7f4d903cf000-7f4d903d6000 r-xp 00000000 fe:01 5549925                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqico.so
7f4d903d6000-7f4d905d5000 ---p 00007000 fe:01 5549925                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqico.so
7f4d905d5000-7f4d905d6000 r--p 00006000 fe:01 5549925                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqico.so
7f4d905d6000-7f4d905d7000 rw-p 00007000 fe:01 5549925                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqico.so
7f4d905d7000-7f4d905de000 r-xp 00000000 fe:01 5549924                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqgif.so
7f4d905de000-7f4d907dd000 ---p 00007000 fe:01 5549924                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqgif.so
7f4d907dd000-7f4d907de000 r--p 00006000 fe:01 5549924                    /nix/store/manj7azahn0qcyhwiibrisxqja7dyn2z-qt-4.8.7/lib/qt4/plugins/imageformats/libqgif.soAborted
</pre>

### Steps to reproduce

Start `clementine`
## Technical details
- System: NixOS
- Nix version: 1.11.4
- Nixpkgs version: 17.03.git.210b3b3184b27be8597f320fc9f337d3997dce94

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19850
