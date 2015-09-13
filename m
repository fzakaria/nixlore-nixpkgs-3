From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 13:29:17 +0000
Message-ID: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Platform:** openSUSE 13.1, x86_64, XFCE
- **Nix version:** 1.9 (stand-alone)
- **nixpkgs version:** Git master
- **Error:** Segmentation fault

After spending a lot of time yesterday debugging things with @ttuegel, it seems that there's a Mesa version mismatch issue between Nix and my OS, leading to certain games segfaulting on boot.

Whereas nixpkgs uses a `10.x` version of Mesa, my system uses a `9.x` version - specifically:
```
sven@linux-etoq:~/projects/nixpkgs/test/bzflag> zypper info Mesa-libGL1
Loading repository data...
Reading installed packages...


Information for package Mesa-libGL1:
------------------------------------
Repository: Main Update Repository
Name: Mesa-libGL1
Version: 9.2.5-61.13.1
Arch: x86_64
Vendor: openSUSE
Installed: Yes
Status: up-to-date
Installed Size: 376.0 KiB
Summary: The GL/GLX runtime of the Mesa 3D graphics library
Description: 
Mesa is a software library for 3D computer graphics that provides a
generic OpenGL implementation for rendering three-dimensional
graphics.

GLX ("OpenGL Extension to the X Window System") provides the
interface connecting OpenGL and the X Window System: it enables
programs wishing to use OpenGL to do so within a window provided by
the X Window System.
```
Build commands used for OpenArena, bzflag and Red Eclipse:
```
sven@linux-etoq:~/projects/nixpkgs/test/openarena> nix-build ../../ -A openarena
sven@linux-etoq:~/projects/nixpkgs/test/bzflag> nix-build ../../ -A bzflag
sven@linux-etoq:~/projects/nixpkgs/test> nix-build ../../ -A redeclipse
```
Red Eclipse is a package I'm working on, it is not currently in nixpkgs. The package in its current state:
``` nix
{ fetchurl, stdenv, SDL, SDL_image, SDL_mixer, zlib, ed }:

let
  mods = {
    base = "94b0475c7c161d4fdb59a9ebe0d740ec07b1934abf348d78d4f127f369d912f8";
    acerspyro = "18718286a72298b0a016d147524bc53094c4ad3897859ec8422131b5acc9bd3f";
    actors = "34825b5bb7f79bf9518e5e48f01ecb720cc559bb969575b93da05b5305c209cb";
    appleflap = "05c5aae92779ef8b6feb74ee396d27001aa8692610c35b33421419dd0d0bc4b2";
    blendbrush = "c0fb3257fd4a9b425bfa015ff0126807af85dbada89223765689e618ad7d4b72";
    caustics = "25b0366b0e434049d382fdeda0b62e38a7fdadf398d714713d829908f10dbb3f";
    crosshairs = "732e0a874ad39d4ee329e4b82badd8e3b513ad4a5a6f7ea5c5c2d30a42839e6e";
    elyvisions = "29d8554151789578cbce17718d911c36e3453ee3b700b96b4ca0b9d4f2391468";
    fonts = "b88246a3a194afd0e3928d447d9e49c8869ce157c005dca2ad7610479344f62a";
    freezurbern = "9669ca25a3cdffaf6172829a1e04dad51f43bf4bd98b794d1574a18dded0c078";
    john = "8d02259d0878b91c2c16b8c323f2bbf8fba521a5694f9bb160ca5f7c32b0bcd2";
    jojo = "a97b45a1e095c11f1b9b5c34ed2f28e6427a784c56fc0a143288638a59cc036a";
    jwin = "539873a19cbafd10499959619199791ebc6feabcde20c4db1e9298dea14c85e4";
    luckystrike = "21516564ba832507ecb93f05d03e662bd4dc0944d7bc800bc1127c96d941b823";
    maps = "71a79ec665e99268637952bd883afcda02345c9944494822fe96b45511c410b8";
    mayhem = "95a9ce7bfa8bc4e38da8197ef85e530e312ba040cf772bae99e84745cc95c9c2";
    mikeplus64 = "57a92abff536d459e413d424e8a948c2951a7f476dbb00831bf54ddfedff42ce";
    misc = "aec506cf659452a717430fe6104e0624eac5bd59f22c64ca5033d65cb4fc15de";
    nobiax = "159e98527ea953e1af8f49808ad61f34d08189b720e070463ff88a4a044b3622";
    particles = "759b46e2d8edc2ac893dd8fce8820b208789d9bc2c63679db35366b88d1e8d71";
    philipk = "ea4daa2e02c13bbb8d0ba18ad7d3dfdc0f39355dccc36c556bbaec88aeaa13e8";
    projectiles = "d2beb17e7b7928718d5c4d9697238027523ddd6a2f168d900b8d599d93ceb075";
    props = "79f474367f808faa7293e73851e0331a354760db0dd0b8d061f1d74b921a70e9";
    skyboxes = "f17df31c857abd7106159e82ba92b252db8ce68df21a893023d3017d8d2ac943";
    sounds = "ebcc960b5e3ecee80e04aec8335554ffdb36ecc030791666903a85cad469dede";
    textures = "a59c604d134bf0e82d31340878c4790060dc82f7a4417ada1d7782da09b3ae3f";
    torley = "4607d60be7080b0ac5c6ef801f158d2ba6e79982e9861eecdd15698a5c2d31b3";
    trak = "78e9bb131fe144b516ce29be6c9f64f2991731e49935576caa3ed999ca2fd377";
    ulukai = "638fb7ac0e0d8eb1f13c7a01d00d31ce7844c06d8907ad2a20ea571b094b3b7e";
    unnamed = "bd7da14d9e715d6dcc2687921f668739d0ba45a9f01350c1b5347e956648a242";
    vanities = "bcd9a0f22314c0bb98fc193f18f04a3cc9f1aa6b83c70a02de34b779cc166ce1";
    vegetation = "c076f3f50caac5bec5889fc8e11028882b7a39cee8560684918c3a0eb847228d";
    weapons = "23d70fb68fe34ba9c952f74b2ec6ca30b9dda8664248db10f5b434cb9c3516be";
    wicked = "0fc5a75c6b0a2a9c90a664e2b9ec958928b3059f03e90228cca547f376532b61";
  };

  createModItem = version: modName: {
    name = modName;
    value = fetchurl {
      name = "${modName}-${version}.tar.gz";
      url = "https://github.com/red-eclipse/${modName}/archive/v${version}.tar.gz";
      sha256 = builtins.getAttr modName mods;
    };
  };

  makeModList = version:
    let
      modNames = builtins.attrNames mods;
      modList = builtins.map
        (createModItem version)
        modNames;
    in
      builtins.listToAttrs modList;

  sources = version: makeModList version;
in
  stdenv.mkDerivation rec {
    name = "red-eclipse-${version}";
    version = "1.5.3";

    sourceRoot = "base-${version}";

    srcs = builtins.attrValues (sources version);

    buildInputs = [SDL SDL_image SDL_mixer zlib ed];

    preBuild = ''
      for i in \
        acerspyro actors appleflap blendbrush caustics crosshairs elyvisions \
        fonts freezurbern john jojo jwin luckystrike maps mayhem mikeplus64 misc \
        nobiax particles philipk projectiles props skyboxes sounds textures \
        torley trak ulukai unnamed vanities vegetation weapons wicked
      do
        rmdir "data/$i"
        mv "../$i-${version}" "data/$i"
      done
    '';

    buildPhase = ''
      runHook preBuild;
      make ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES} -l''${NIX_BUILD_CORES}} -C src/ prefix=$out system-install
    '';

    installPhase = ''

    '';
  }
```
Both bzflag and Red Eclipse fail in the same way:
```
sven@linux-etoq:~/projects/nixpkgs/test/bzflag> LD_LIBRARY_PATH=~/libgl-shim/ result/bin/bzflag 
Segmentation fault
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ result/bin/redeclipse
Segmentation fault
```
The `LD_LIBRARY_PATH` is using [this method](https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-139655485) of linking against the system-native libGL, rather than using the Nix-packaged one (as this is a non-NixOS system).

However, upon discovering that the regular libGL on my system is actually _not_ in `/usr/lib64` but rather in an fglrx-specific directory (and using the one in `/usr/lib64` would only give access to `swrast`), I wrote a `find-lib-gl.sh` as follows:
``` bash
ldd `which glxinfo` | grep libGL | sed -r 's/.+libGL\.so\.1 => (.+) \(.+/\1/m'
```
Which in my case outputs:
```
sven@linux-etoq:~/projects/nixpkgs/test> ~/find-libgl.sh 
/usr/X11R6/lib64/libGL.so.1
```
... and I copied and patched _that_ file into my shim directory, instead of `/usr/lib64/libGL.so.1`.

OpenArena _does_ work with my newly patched libGL, but bzflag and Red Eclipse do not. It's not clear to me where the difference is.

`gdb` output for Red Eclipse (running from `result/lib/redeclipse` directly, because of how Red Eclipse looks for its data and configuration files):
```
sven@linux-etoq:~/projects/nixpkgs/test/result/lib/redeclipse> LD_LIBRARY_PATH=~/libgl-shim/ gdb redeclipse
GNU gdb (GDB; openSUSE 13.1) 7.6.50.20130731-cvs
Copyright (C) 2013 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.  Type "show copying"
and "show warranty" for details.
This GDB was configured as "x86_64-suse-linux".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://bugs.opensuse.org/>.
Find the GDB manual and other documentation resources online at:
<http://www.gnu.org/software/gdb/documentation/>.
For help, type "help".
Type "apropos word" to search for commands related to "word".
..
Reading symbols from /nix/store/wbiq5zzdzc0d2j3y6g0yfy06qbi0i8lw-red-eclipse-1.5.3/lib/redeclipse/redeclipse...(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/wbiq5zzdzc0d2j3y6g0yfy06qbi0i8lw-red-eclipse-1.5.3/lib/redeclipse/redeclipse 
warning: File "/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libthread_db-1.0.so" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libthread_db-1.0.so
line to your configuration file "/home/sven/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/sven/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.
Missing separate debuginfo for /home/sven/libgl-shim/libGL.so.1
warning: File "/nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/libstdc++.so.6.0.20-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
Missing separate debuginfo for /usr/X11R6/lib64/modules/dri/fglrx_dri.so
Missing separate debuginfo for /usr/lib64/libXinerama.so.1
Try: zypper install -C "debuginfo(build-id)=1e4fd16b4219872ba01206ff9d4fb163aae72d00"

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff09241a7 in ?? () from /usr/X11R6/lib64/modules/dri/fglrx_dri.so
```
The linking (through the shim) does appear to work correctly. Here is the `ldd` output, using the Nix-provided `ldd`, and taking into account the environment that is set up by the wrapper script(s).

**OpenArena:**
```
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ LD_LIBRARY_PATH=/nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib:/nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib:/nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd /nix/store/qnssnin0hayb4vfanq0nlm5wwnbvcrz5-openarena-0.8.8/openarena-0.8.8/openarena.x86_64
    linux-vdso.so.1 (0x00007ffd81ef0000)
    libSDL-1.2.so.0 => /nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007fc861be8000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007fc8619d8000)
    libvorbisfile.so.3 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisfile.so.3 (0x00007fc8617c8000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007fc861590000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007fc861388000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007fc861180000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007fc860f78000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007fc860c70000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007fc8608d0000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007fc8605a8000)
    libpulse-simple.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007fc8603a0000)
    libpulse.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007fc860150000)
    libpulsecommon-6.0.so => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007fc85fed0000)
    libjson-c.so.2 => /nix/store/2jmm5hdpmfirdl80jyiakvjlilp6gldv-json-c-0.12/lib/libjson-c.so.2 (0x00007fc85fcc0000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007fc85fa58000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007fc85f7e0000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007fc85f528000)
    libdbus-1.so.3 => /nix/store/byb21384hrw1fsh9rzzrvkq3bmm0dlv8-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007fc85f2e0000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007fc85f0d8000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007fc85ed98000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007fc85eb80000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007fc85e970000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007fc85e760000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007fc85e540000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007fc861e80000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007fc85e338000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007fc85e118000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007fc85df10000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fc85dd08000)
```
**Red Eclipse:**
```
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd result/lib/redeclipse/redeclipse
    linux-vdso.so.1 (0x00007ffc856f0000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007fc0bf7d0000)
    libSDL-1.2.so.0 => /nix/store/9sy7rrin9rd4j83mjwmgwc179s81miqg-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007fc0bf538000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007fc0bf318000)
    libSDL_image-1.2.so.0 => /nix/store/rzd2mf38xlwscky57mj5pbpgqk05viyh-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0 (0x00007fc0bf0f8000)
    libSDL_mixer-1.2.so.0 => /nix/store/j7i02c53qcwbdlzj9rhc8314j2b2ah5h-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0 (0x00007fc0beea8000)
    libz.so.1 => /nix/store/alsvwzkiw4b7ip38l4nlfjijdvg3fvzn-zlib-1.2.8/lib/libz.so.1 (0x00007fc0bec90000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007fc0bea80000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007fc0be878000)
    libstdc++.so.6 => /nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/libstdc++.so.6 (0x00007fc0be568000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007fc0be260000)
    libgcc_s.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libgcc_s.so.1 (0x00007fc0be048000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007fc0bdca8000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007fc0bda88000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007fc0bd880000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fc0bd678000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007fc0bd470000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007fc0bd148000)
    libpulse-simple.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007fc0bcf40000)
    libpulse.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007fc0bccf0000)
    libpulsecommon-6.0.so => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007fc0bca70000)
    libjson-c.so.2 => /nix/store/jaklgzhv2qcq9h71w95sw0c49dbrqc7r-json-c-0.12/lib/libjson-c.so.2 (0x00007fc0bc860000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007fc0bc5f8000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007fc0bc380000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007fc0bc0c8000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007fc0bbe90000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007fc0bbc88000)
    libdbus-1.so.3 => /nix/store/s42mk8l35nh0p3li6qq9gmpmq37dh7qf-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007fc0bba40000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007fc0bb838000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007fc0bb620000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007fc0bb410000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007fc0bb200000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007fc0bfb10000)
    libpng16.so.16 => /nix/store/kxrznj68yq3ph6m2wc1vbxh4qw6ql2f2-libpng-apng-1.6.18/lib/libpng16.so.16 (0x00007fc0bafc8000)
    libjpeg.so.62 => /nix/store/pfgx11m6kr910i2xrs3679faz3v67plf-libjpeg-turbo-1.4.1/lib/libjpeg.so.62 (0x00007fc0bad60000)
    libtiff.so.5 => /nix/store/pgs7icihncbf27n1jvlb30zbxwf7q5zc-libtiff-4.0.4beta/lib/libtiff.so.5 (0x00007fc0baae8000)
    libfluidsynth.so.1 => /nix/store/sjx30jsbj84slvc6lp9riary46llqmfl-fluidsynth-1.1.6/lib/libfluidsynth.so.1 (0x00007fc0ba818000)
    libvorbisfile.so.3 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisfile.so.3 (0x00007fc0ba608000)
    libsmpeg-0.4.so.0 => /nix/store/1rf3z0498vinjw4jjk4rx6fvnq55ahgm-smpeg-svn390/lib/libsmpeg-0.4.so.0 (0x00007fc0ba3a8000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007fc0ba1a0000)
    liblzma.so.5 => /nix/store/ivp3pna40wrq4i2whp4ijksfi4b8z58k-xz-5.2.1/lib/liblzma.so.5 (0x00007fc0b9f78000)
    libjack.so.0 => /nix/store/rhrj3y0nvxk0699jnrlfx30sh92nnxfc-libjack2-2015-06-02/lib/libjack.so.0 (0x00007fc0b9d18000)
    libgthread-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libgthread-2.0.so.0 (0x00007fc0b9b10000)
    libglib-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libglib-2.0.so.0 (0x00007fc0b97d8000)
    libopus.so.0 => /nix/store/984qsrday6gg7fv7m9r7dg8dv7x2fsxs-libopus-1.1/lib/libopus.so.0 (0x00007fc0b9588000)
```
**bzflag:**
```
sven@linux-etoq:~/projects/nixpkgs/test/bzflag> LD_LIBRARY_PATH=~/libgl-shim/ /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd result/bin/bzflag               
    linux-vdso.so.1 (0x00007ffda8b58000)
    libSDL-1.2.so.0 => /nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007f4ebd8b0000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007f4ebd588000)
    libpulse-simple.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007f4ebd380000)
    libpulse.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007f4ebd130000)
    libpulsecommon-6.0.so => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007f4ebceb0000)
    libjson-c.so.2 => /nix/store/2jmm5hdpmfirdl80jyiakvjlilp6gldv-json-c-0.12/lib/libjson-c.so.2 (0x00007f4ebcca0000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007f4ebca38000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007f4ebc7c0000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007f4ebc508000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007f4ebc2d0000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007f4ebc0c8000)
    libdbus-1.so.3 => /nix/store/byb21384hrw1fsh9rzzrvkq3bmm0dlv8-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007f4ebbe80000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007f4ebbc78000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007f4ebba70000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007f4ebb868000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007f4ebb658000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007f4ebb448000)
    libGLU.so.1 => /nix/store/ldp4bm03b9vkmymzpvgqas1p0k58icqz-mesa-10.6.5/lib/libGLU.so.1 (0x00007f4ebb1c8000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007f4ebafb8000)
    libXxf86vm.so.1 => /nix/store/2vi8ac37awm4jscxavg8nf1p03w6ph0v-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007f4ebadb0000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007f4ebab98000)
    libSM.so.6 => /nix/store/64azqpprhmq7k4c2m877jxq5cjgq5x9g-libSM-1.2.2/lib/libSM.so.6 (0x00007f4eba990000)
    libICE.so.6 => /nix/store/dkajwpq9mmiznq16gf38n4mqiirysvfc-libICE-1.0.9/lib/libICE.so.6 (0x00007f4eba770000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007f4eba430000)
    libGLEW.so.1.11 => /nix/store/nbpis3hi1djqhc6yxrhm3l2ay2x044cj-glew-1.11.0/lib/libGLEW.so.1.11 (0x00007f4eba198000)
    libcurl.so.4 => /nix/store/fwh3ygh58ds40kbd9jiyp4rcrvi0zw9n-curl-7.43.0/lib/libcurl.so.4 (0x00007f4eb9f28000)
    libssh2.so.1 => /nix/store/xb60as50jw9617ikkl9jkva2x6i8jawa-libssh2-1.6.0/lib/libssh2.so.1 (0x00007f4eb9cf8000)
    libssl.so.1.0.0 => /nix/store/myvm6vrbckar8id33iy1gfzsv7p870zi-openssl-1.0.1p/lib/libssl.so.1.0.0 (0x00007f4eb9a88000)
    libcrypto.so.1.0.0 => /nix/store/myvm6vrbckar8id33iy1gfzsv7p870zi-openssl-1.0.1p/lib/libcrypto.so.1.0.0 (0x00007f4eb9698000)
    libz.so.1 => /nix/store/alsvwzkiw4b7ip38l4nlfjijdvg3fvzn-zlib-1.2.8/lib/libz.so.1 (0x00007f4eb9480000)
    libstdc++.so.6 => /nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/../lib64/libstdc++.so.6 (0x00007f4eb9170000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007f4eb8f50000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007f4eb8c48000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007f4eb88a8000)
    libgcc_s.so.1 => /nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/../lib64/libgcc_s.so.1 (0x00007f4eb8690000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007f4ebdb48000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007f4eb8488000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007f4eb8268000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007f4eb8060000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007f4eb7e58000)
    libexpat.so.1 => /nix/store/6vrrwl9cp39rvp324nnb05iacbzn732z-expat-2.1.0/lib/libexpat.so.1 (0x00007f4eb7c28000)
    libglapi.so.0 => /nix/store/dh0zljw6r71m91cq20pch4wrpffzf94v-mesa-noglu-10.6.5/lib/libglapi.so.0 (0x00007f4eb79f8000)
    libXdamage.so.1 => /nix/store/4ms2h0yd7rw1yb9pa00f5s4zp68qay1p-libXdamage-1.1.4/lib/libXdamage.so.1 (0x00007f4eb77f0000)
    libXfixes.so.3 => /nix/store/5n8b9dg83xrgn35wfbn9hzy9j1q56sps-libXfixes-5.0.1/lib/libXfixes.so.3 (0x00007f4eb75e8000)
    libX11-xcb.so.1 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11-xcb.so.1 (0x00007f4eb73e0000)
    libxcb-glx.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-glx.so.0 (0x00007f4eb71c8000)
    libxcb-dri2.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-dri2.so.0 (0x00007f4eb6fc0000)
    libxcb-dri3.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-dri3.so.0 (0x00007f4eb6db8000)
    libxcb-present.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-present.so.0 (0x00007f4eb6bb0000)
    libxcb-randr.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-randr.so.0 (0x00007f4eb69a0000)
    libxcb-xfixes.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-xfixes.so.0 (0x00007f4eb6798000)
    libxcb-render.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-render.so.0 (0x00007f4eb6588000)
    libxcb-shape.so.0 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-shape.so.0 (0x00007f4eb6380000)
    libxcb-sync.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb-sync.so.1 (0x00007f4eb6178000)
    libxshmfence.so.1 => /nix/store/crcnkjlavdrvapw8wqrd6kqzwbay60xv-libxshmfence-1.2/lib/libxshmfence.so.1 (0x00007f4eb5f70000)
    libdrm.so.2 => /nix/store/j00x1sblqvnq0vpii6kcxnj89lz2armf-libdrm-2.4.64/lib/libdrm.so.2 (0x00007f4eb5d60000)
    libuuid.so.1 => /nix/store/nzq4igi8ls5pszvzy96jq1h23shyqdrj-util-linux-2.26.2/lib/libuuid.so.1 (0x00007f4eb5b58000)
```
CCing @vcunat on this, as suggested by @ttuegel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9840
