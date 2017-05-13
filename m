From: "stanipintjuk" <stanipintjuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Borderlands 2 crashes when trying to download hotfix
Date: Sat, 13 May 2017 19:58:02 +0000
Message-ID: <25443.c301271240@nixpkgs.nixlore.dev>
In-Reply-To: <25443@nixpkgs.nixlore.dev>
References: <25443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25443#issuecomment-301271240
X-GitHub-Login: stanipintjuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem.

I have done some investigating and these are my results:

* ```ldd``` doesn't complain about any missing libraries.

```
./Borderlands2_bak: /steamrt/i386/lib/i386-linux-gnu/libdbus-1.so.3: no version information available (required by /nix/store/6ypyfg3r421vnxxxiyxq4x23vnqxjzfh-libpulseaudio-10.0/lib/pulseaudio/libpulsecommon-10.0.so)
        linux-gate.so.1 (0xf77a2000)
        /home/stani/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so (0xf7768000)
        libsteam_api.so => ./libsteam_api.so (0xf7758000)
        libcrypto.so.1.0.0 => ./libcrypto.so.1.0.0 (0xf75ab000)
        libX11.so.6 => /steamrt/i386/usr/lib/i386-linux-gnu/libX11.so.6 (0xf7477000)
        libGL.so.1 => /run/opengl-driver-32/lib/libGL.so.1 (0xf73cb000)
        libz.so.1 => /steamrt/i386/lib/i386-linux-gnu/libz.so.1 (0xf73b5000)
        libpthread.so.0 => /usr/lib32/libpthread.so.0 (0xf7397000)
        librt.so.1 => /usr/lib32/librt.so.1 (0xf738e000)
        libdl.so.2 => /usr/lib32/libdl.so.2 (0xf7389000)
        libm.so.6 => /usr/lib32/libm.so.6 (0xf732e000)
        libuuid.so.1 => /steamrt/i386/lib/i386-linux-gnu/libuuid.so.1 (0xf7328000)
        libc++.so.1 => ./libc++.so.1 (0xf727e000)
        libcxxrt.so => ./libcxxrt.so (0xf725f000)
        libc.so.6 => /usr/lib32/libc.so.6 (0xf70a5000)
        libgcc_s.so.1 => /steamrt/i386/lib/i386-linux-gnu/libgcc_s.so.1 (0xf708a000)
        libiconv.so.2 => ./libiconv.so.2 (0xf6fa6000)
        libstdc++.so.6 => /steamrt/i386/usr/lib/i386-linux-gnu/libstdc++.so.6 (0xf6ebd000)
        libssl.so.1.0.0 => ./libssl.so.1.0.0 (0xf6e67000)
        libopenal.so.1 => /steamrt/i386/lib/libopenal.so.1 (0xf6dc8000)
        /lib/ld-linux.so.2 (0xf77a4000)
        libxcb.so.1 => /steamrt/i386/usr/lib/i386-linux-gnu/libxcb.so.1 (0xf6da6000)
        libXext.so.6 => /steamrt/i386/usr/lib/i386-linux-gnu/libXext.so.6 (0xf6d94000)
        libasound.so.2 => /steamrt/i386/lib/libasound.so.2 (0xf6c72000)
        libpulse.so.0 => /steamrt/i386/lib/libpulse.so.0 (0xf6c17000)
        libXau.so.6 => /steamrt/i386/usr/lib/i386-linux-gnu/libXau.so.6 (0xf6c11000)
        libXdmcp.so.6 => /steamrt/i386/usr/lib/i386-linux-gnu/libXdmcp.so.6 (0xf6c0a000)
        libpulsecommon-10.0.so => /nix/store/6ypyfg3r421vnxxxiyxq4x23vnqxjzfh-libpulseaudio-10.0/lib/pulseaudio/libpulsecommon-10.0.so (0xf6b7d000)
        libsndfile.so.1 => /steamrt/i386/usr/lib/i386-linux-gnu/libsndfile.so.1 (0xf6b0b000)
        libFLAC.so.8 => /steamrt/i386/usr/lib/i386-linux-gnu/libFLAC.so.8 (0xf6abd000)
        libvorbisenc.so.2 => /steamrt/i386/usr/lib/i386-linux-gnu/libvorbisenc.so.2 (0xf6945000)
        libvorbis.so.0 => /steamrt/i386/usr/lib/i386-linux-gnu/libvorbis.so.0 (0xf691a000)
        libogg.so.0 => /steamrt/i386/usr/lib/i386-linux-gnu/libogg.so.0 (0xf6910000)
        libdbus-1.so.3 => /steamrt/i386/lib/i386-linux-gnu/libdbus-1.so.3 (0xf68c6000)
        libsystemd.so.0 => /nix/store/s4dd533qfvbrnjh8ryyzhq45m0h2kxhp-systemd-232-lib/lib/libsystemd.so.0 (0xf6836000)
        libcap.so.2 => /steamrt/i386/lib/i386-linux-gnu/libcap.so.2 (0xf6830000)
        libresolv.so.2 => /usr/lib32/libresolv.so.2 (0xf6819000)
        liblzma.so.5 => /nix/store/cijfycgfilg76p91m37blvz0m27pchig-xz-5.2.3/lib/liblzma.so.5 (0xf67ee000)
        liblz4.so.1 => /nix/store/ndv58ld00rj8f8glyax0hbixjamrnyz9-lz4-131/lib/liblz4.so.1 (0xf67db000)
        libgcrypt.so.20 => /nix/store/3hzinps6j8hgj3wcxf1xr6cjz21x8dhb-libgcrypt-1.7.6/lib/libgcrypt.so.20 (0xf670d000)
        libgpg-error.so.0 => /steamrt/i386/lib/libgpg-error.so.0 (0xf66f3000)
```

* Running Borderlands 2 through steam with the 64bit libraries removed from ```LD_LIBRARY_PATH```
it instead complains about libGL being the wrong class

```
Setting breakpad minidump AppID = 49520
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198188863205 [API loaded no]
ERROR: ld.so: object '/home/stani/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
sh: error while loading shared libraries: libGL.so.1: wrong ELF class: ELFCLASS32
ERROR: ld.so: object '/home/stani/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
sh: error while loading shared libraries: libGL.so.1: wrong ELF class: ELFCLASS32
```

Seems that it needs the 64bit libGL, but why would a 32bit game want to use a 64bit lib?
