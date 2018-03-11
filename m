From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim crashes with glibc relocation error
Date: Sun, 11 Mar 2018 18:24:08 +0000
Message-ID: <36791.c372136978@nixpkgs.nixlore.dev>
In-Reply-To: <36791@nixpkgs.nixlore.dev>
References: <36791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36791#issuecomment-372136978
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All my channels (system and user) are on unstable right now. I ran `nix-channel --update` and `nix-env -u` to ensure that my userenv is up to date. It seems that LD_LIBRARY_PATH is the problem. Clearing it solves the problem. 

Before clearing it my LD_LIBRARY_PATH is (only nix no individual seetings):

```
/nix/store/5mm2z9h5yd5sz47gvb2ajy9cdrdx33p7-dbus-1.10.16-lib/lib:/nix/store/zn7bynb1ga8mpyfmpfkrakdm9fgfzwhj-gtk+-2.24.31/lib:/nix/store/g0sldw8m9yxdr2qkwa2fm7g3iznapwss-gconf-2.32.4/lib:/nix/store/drppp523rzzlb0y3pkmk6vjs5418v40p-python-2.7.13/lib:/nix/store/6f73f1hw1frnfqp6bqn12vk1xw2fmjsb-libutempter-1.1.6/lib:/nix/store/qp9llri2ciscw78hdlgmdm8lc4rv5x0r-vte-0.28.2/lib:/nix/store/wnxskmdx7r7kjq6bj908rgzvfxd4naxf-keybinder-0.3.0/lib:/nix/store/abw9a1shahmh2jdmwfmq0kmdlg3f58iy-gnome-common-3.18.0/lib:/run/opengl-driver/lib
```

from that it ends up with a mixed glibc setting (`ldd ``which vim`` | grep glibc`)
```
        libm.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libm.so.6 (0x00007f24c0a40000)
	libdl.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2 (0x00007f24c05cf000)
	libpthread.so.0 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libpthread.so.0 (0x00007f24c0183000)
	libutil.so.1 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libutil.so.1 (0x00007f24bff80000)
	libc.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6 (0x00007f24bfbce000)
	libresolv.so.2 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/libresolv.so.2 (0x00007f24bac24000)
	librt.so.1 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/librt.so.1 (0x00007f24ba384000)
	/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib64/ld-linux-x86-64.so.2 (0x00007f24c2604000)
```
The problem is caused by the dbus path:

```
$ ldd /nix/store/5mm2z9h5yd5sz47gvb2ajy9cdrdx33p7-dbus-1.10.16-lib/lib/libdbus-1.so | grep glibc
	libpthread.so.0 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/libpthread.so.0 (0x00007f9418891000)
	libc.so.6 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/libc.so.6 (0x00007f94184f2000)
	/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib64/ld-linux-x86-64.so.2 (0x00007f9418cff000)
	libresolv.so.2 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/libresolv.so.2 (0x00007f94182dc000)
	librt.so.1 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/librt.so.1 (0x00007f9417ecf000)
	libm.so.6 => /nix/store/jh5w04046mfpl6i7mcfd0xp6cgz1xi7s-glibc-2.25/lib/libm.so.6 (0x00007f9417bbc000)
```

Any idea why an old dbus path pops up here (the system version 1.10.24)?
