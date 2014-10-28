From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hammer - new package
Date: Tue, 28 Oct 2014 08:26:29 +0000
Message-ID: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Created default.nix in `pkgs/development/tools/parsers/hammer` then added entry to `all-packages.nix`

Contents of `default.nix`: 

```
    { stdenv, fetchurl, glib, pkgconfig, python, scons}:

    stdenv.mkDerivation rec {

    name = "hammer-${version}";
    version = "1.0.0-rc3";

    src = fetchurl {
        url = "https://github.com/UpstandingHackers/hammer/archive/v${version}.tar.gz";
        sha256 = "0f8xljrw0pdvbmvilac6q9r5iz5in52gp2yvm7bl4pxjwyy08h01";
    };

    buildInputs = [ glib pkgconfig python scons ];

    buildPhase = "scons prefix=$out";

    installPhase = ''
                 scons install
                 '';

    meta = with stdenv.lib; {
         description = "Hammer is a parsing library. Like many modern parsing libraries,
                   it provides a parser combinator interface for writing grammars
                   as inline domain-specific languages, but Hammer also provides a
                   variety of parsing backends. It's also bit-oriented rather than
                   character-oriented, making it ideal for parsing binary data such
                   as images, network packets, audio, and executables.";
         homepage = https://github.com/UpstandingHackers/hammer;
         license = licenses.gpl2;
         platforms = platforms.linux;
         };
    }
```

The output after executing `nix-build -A hammer` is:

```
    [~/nixdev/nixpkgs]$ nix-build -A hammer
    these derivations will be built:
      /nix/store/692dhrjkrpsbdfx8mnqa7qgn79s7zfx0-hammer-1.0.0-rc3.drv
    building path(s) `/nix/store/zr1dja5di5kyc06fgry68fj55cclv38d-hammer-1.0.0-rc3'
    building /nix/store/zr1dja5di5kyc06fgry68fj55cclv38d-hammer-1.0.0-rc3
    unpacking sources
    unpacking source archive /nix/store/gwfian80ggrwm00fqmigrxkbym3pr66z-v1.0.0-rc3.tar.gz
    source root is hammer-1.0.0-rc3
    patching sources
    configuring
    no configure script, doing nothing
    building
    scons: Reading SConscript files ...
    Package glib-2.0 was not found in the pkg-config search path.
    Perhaps you should add the directory containing `glib-2.0.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'glib-2.0' found
    OSError: 'pkg-config --cflags --libs glib-2.0' exited 1:
      File "/tmp/nix-build-hammer-1.0.0-rc3.drv-0/hammer-1.0.0-rc3/SConstruct", line 120:
        lib = env.SConscript(["src/SConscript"], variant_dir='$BUILD_BASE/src')
      File "/nix/store/k5fbsywg0ifs7g6jankdw65w9dsf8qwv-scons-2.3.4/lib/python2.7/site-packages/SCons/Script/SConscript.py", line 551:
        return _SConscript(self.fs, *files, **subst_kw)
      File "/nix/store/k5fbsywg0ifs7g6jankdw65w9dsf8qwv-scons-2.3.4/lib/python2.7/site-packages/SCons/Script/SConscript.py", line 260:
        exec _file_ in call_stack[-1].globals
      File "/tmp/nix-build-hammer-1.0.0-rc3.drv-0/hammer-1.0.0-rc3/build/opt/src/SConscript", line 82:
        testenv.ParseConfig('pkg-config --cflags --libs glib-2.0')
      File "/nix/store/k5fbsywg0ifs7g6jankdw65w9dsf8qwv-scons-2.3.4/lib/python2.7/site-packages/SCons/Environment.py", line 1579:
        return function(self, self.backtick(command))
      File "/nix/store/k5fbsywg0ifs7g6jankdw65w9dsf8qwv-scons-2.3.4/lib/python2.7/site-packages/SCons/Environment.py", line 597:
        raise OSError("'%s' exited %d" % (command, status))
    builder for `/nix/store/692dhrjkrpsbdfx8mnqa7qgn79s7zfx0-hammer-1.0.0-rc3.drv' failed with exit code 2
    error: build of `/nix/store/692dhrjkrpsbdfx8mnqa7qgn79s7zfx0-hammer-1.0.0-rc3.drv' failed
```
- I've echo'ed `$PKG_CONFIG_PATH` on my system (after creating an environment for the build) and glib is certainly on the `$PKG_CONFIG_PATH`.

```
pythonEnv:[stewart@rivergod:~/nixdev/nixpkgs/pkgs/development/tools/parsing/hammer]$ pkg-config --cflags --libs glib-2.0
-I/nix/store/5lg0s2rxgb5g2hhnld4aclhc2l7sx73y-glib-2.40.0/include/glib-2.0 -I/nix/store/5lg0s2rxgb5g2hhnld4aclhc2l7sx73y-glib-2.40.0/lib/glib-2.0/include -L/nix/store/5lg0s2rxgb5g2hhnld4aclhc2l7sx73y-glib-2.40.0/lib -lglib-2.0 

pythonEnv:[stewart@rivergod:~/nixdev/nixpkgs/pkgs/development/tools/parsing/hammer]$ echo $PKG_CONFIG_PATH
/home/stewart/.nix-profile/lib/pkgconfig:/nix/var/nix/profiles/default/lib/pkgconfig:/run/current-system/sw/lib/pkgconfig:/nix/store/2rv6ya6sdkbfmpsrclzpknyl7myfpkqy-python-2.7.8/lib/pkgconfig:/nix/store/5lg0s2rxgb5g2hhnld4aclhc2l7sx73y-glib-2.40.0/lib/pkgconfig:/nix/store/6jvr2bi18p8dvgmw9l4akicd5ww4l0gq-pcre-8.35/lib/pkgconfig:/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8/lib/pkgconfig:/nix/store/by51b7f4rph8q6gf3g0i3dm0vyb20jhb-libffi-3.0.13/lib/pkgconfig:/nix/store/65mvlkllg9sg0q88fad8mj4sxl89lr3f-PyQt-x11-gpl-4.10.2/lib/pkgconfig:/nix/store/2xbjdzbqh75iyb848gyrvj0xi9vg5cx7-liblapack-3.4.1/lib/pkgconfig:/nix/store/s1n8g01x9slks39amxigr6l21gz2kp6n-freetype-2.5.3/lib/pkgconfig:/nix/store/xi6jimqv2gaxq8hks3vx9imnipmwizqv-libpng-1.6.13/lib/pkgconfig
```

(Note I ask this here as IRC is currently asleep)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4694
