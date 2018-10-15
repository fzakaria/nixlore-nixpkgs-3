From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 04:27:02 +0000
Message-ID: <43133.c429704926@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429704926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me:
```ShellSession
$ nix-build -A libsignon-glib
these derivations will be built:
  /nix/store/yqjac6mpw8vjbqgpcv0nbnw71wdzz1g5-libsignon-glib-2.0.drv
building '/nix/store/yqjac6mpw8vjbqgpcv0nbnw71wdzz1g5-libsignon-glib-2.0.drv'...
unpacking sources
unpacking source archive /nix/store/kqx838bxrfk7v3w8wlc38syzw4kngqyn-libsignon-glib
source root is libsignon-glib
patching sources
applying patch /nix/store/08bdypwzh2cgamqa4vk2j6lammfkpgfv-override-dir.patch
patching file meson_options.txt
patching file pygobject/meson.build
patching script interpreter paths in build-aux/gen-error-map.py
configuring
meson flags: --buildtype=release         --libdir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/lib --libexecdir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/libexec         --bindir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/bin --sbindir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/sbin         --includedir=/nix/store/c39r0z7ipj86ng8rijq1941x48x06xw2-libsignon-glib-2.0-dev/include         --mandir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/share/man --infodir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/share/info         --localedir=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0/share/locale         -Dauto_features=disabled         --prefix=/nix/store/mscgrgxlpi84w1a4blqbjx74fgwrh79w-libsignon-glib-2.0 -Dintrospection=true -Dpygi-overrides-dir=/nix/store/r907khyam8r3jk6gw330ghqw12yz7bjh-libsignon-glib-2.0-py/lib/python3.6/site-packages/gi/overrides 
The Meson build system
Version: 0.46.1
Source dir: /tmp/nix-build-libsignon-glib-2.0.drv-0/libsignon-glib
Build dir: /tmp/nix-build-libsignon-glib-2.0.drv-0/libsignon-glib/build
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.
Project name: libsignon-glib
Native C compiler: /nix/store/7qv7drgc2jadd5r0xi3mfvvf570v2r7s-gcc-wrapper-7.3.0/bin/cc (gcc 7.3.0 "gcc (GCC) 7.3.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/yclh9nl441sf3ws07qc3v57xi9h4yrkm-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Native dependency gio-2.0 found: YES 2.56.0
Native dependency gio-unix-2.0 found: YES 2.56.0
Native dependency glib-2.0 found: YES 2.56.0
Native dependency gobject-2.0 found: YES 2.56.0
Native dependency check found: YES 0.12.0
Native dependency glib-2.0 found: YES 2.56.0
Program python found: YES (/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python)
Native dependency gobject-introspection-1.0 found: YES 1.56.0
Configuring version.xml using configuration
Program python3 found: YES (/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3)
Program dbus-test-runner found: NO
Message: Using existing D-Bus session and signond instance
Build targets in project: 14
Found ninja-1.8.2 at /nix/store/hzhsq18lw0q6zqkmjb1qgrb6nsdfqds5-ninja-1.8.2/bin/ninja
meson: enabled parallel building
building
build flags: -j8 -l8
[1/29] Generating sso-auth-session-gen-gdbus with a custom command.
[2/29] Generating signon-marshal_c with a custom command.
INFO: Reading ../libsignon-glib/signon-marshal.list...
[3/29] Generating sso-auth-service-gen-gdbus with a custom command.
[4/29] Generating sso-identity-gen-gdbus with a custom command.
[5/29] Generating signon-marshal_h with a custom command.
INFO: Reading ../libsignon-glib/signon-marshal.list...
[6/29] Generating signon-errors-map.c with a custom command.
[7/29] Compiling C object 'tests/tests@@signon-glib-checksuite@exe/check_signon.c.o'.
FAILED: tests/tests@@signon-glib-checksuite@exe/check_signon.c.o 
/nix/store/7qv7drgc2jadd5r0xi3mfvvf570v2r7s-gcc-wrapper-7.3.0/bin/cc -Itests/tests@@signon-glib-checksuite@exe -Itests -I../tests -I. -I../ -Ilibsignon-glib -I../libsignon-glib -I/nix/store/y9pfyqh3mgd4xg9w3hb3c4mxbcm0s3mj-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/nndjz8l466v2i8rjcc339qalf77gichr-glib-2.56.0/lib/glib-2.0/include -I/nix/store/y9pfyqh3mgd4xg9w3hb3c4mxbcm0s3mj-glib-2.56.0-dev/include/gio-unix-2.0/ -I/nix/store/2fn9s2991cfsgszr8vslaz382s4pnka2-check-0.12.0/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -O3 -pthread  -MD -MQ 'tests/tests@@signon-glib-checksuite@exe/check_signon.c.o' -MF 'tests/tests@@signon-glib-checksuite@exe/check_signon.c.o.d' -o 'tests/tests@@signon-glib-checksuite@exe/check_signon.c.o' -c ../tests/check_signon.c
In file included from ../tests/check_signon.c:36:0:
../libsignon-glib/signon-errors.h:31:10: fatal error: libsignon-glib/signon-enum-types.h: No such file or directory
 #include <libsignon-glib/signon-enum-types.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[8/29] Generating signon-enum-types.c with a meson_exe.py custom command.
[9/29] Generating signon-enum-types.h with a meson_exe.py custom command.
ninja: build stopped: subcommand failed.
builder for '/nix/store/yqjac6mpw8vjbqgpcv0nbnw71wdzz1g5-libsignon-glib-2.0.drv' failed with exit code 1
error: build of '/nix/store/yqjac6mpw8vjbqgpcv0nbnw71wdzz1g5-libsignon-glib-2.0.drv' failed
```
`signon_enum_types` probably needs to added to https://gitlab.com/accounts-sso/libsignon-glib/blob/80e08a8045d2e91f0c460c94d0356d471b0f8178/tests/meson.build#L3
