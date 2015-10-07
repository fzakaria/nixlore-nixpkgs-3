From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 07 Oct 2015 13:00:17 +0000
Message-ID: <9415.c146189582@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-146189582
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this according to the instructions of joepie91 above, since I wanted to use OpenSCAD from Nix on Debian Jessie with Intel HD graphics (Haswell). Copying/patching `libGL.so.1` was not enough, and glxinfo/OpenSCAD/OpenArena failed because they couldn't find `i965_dri.so`. Adding `i965_dri.so` also wasn't enough, because i965_dri.so needed some more libraries to be loaded. After adding these libraries, it worked. :)

**The contents of my ~/.nix-libs is now:**

```
libGL.so -> libGL.so.1.2.0
libGL.so.1 -> libGL.so.1.2.0
libGL.so.1.2.0
libpciaccess.so.0
dri/i965_dri.so
# edit: removed libz.so.1
```

**Commands used:**

```
mkdir ~/.nix_libs
rsync -aszvi /usr/lib/x86_64-linux-gnu/libGL.* ~/.nix_libs/
patchelf --set-rpath /lib:/usr/lib:/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu ~/.nix_libs/libGL.so.1.2.0

mkdir ~/.nix_libs/dri
rsync -aszvi /usr/lib/x86_64-linux-gnu/dri/i965_dri.so ~/.nix_libs/dri/
patchelf --set-rpath /lib:/usr/lib:/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu ~/.nix_libs/dri/i965_dri.so

cp -pi /nix/store/0fp3kp6kx12wqs593xwk7l6pbq0dkrdp-libpciaccess-0.13.4/lib/libpciaccess.so.0 ~/.nix_libs/

# edit: now works without the following lines
# (for OpenArena additionally:)
# (cp -pi /nix/store/31w31mc8immhpnmxvcl4l0fvc3i5iwh0-zlib-1.2.8/lib/libz.so.1 ~/.nix_libs/)
```

**How to find out which libraries are required in ~/.nix_libs for some program:**
1. Follow joepie91's instructions:
   
   ```
   mkdir ~/.nix_libs
   rsync -aszvi /usr/lib/x86_64-linux-gnu/libGL.* ~/.nix_libs/
   patchelf --set-rpath /lib:/usr/lib:/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu ~/.nix_libs/libGL.so.1.2.0
   ```
2. Run your program (e.g. glxinfo, openscad or openarena) with LD_LIBRARY_PATH:
   
   ```
   LD_LIBRARY_PATH=~/.nix_libs openscad
   ```
3. If the program does not start or OpenGL does not work, search the error-message in the output (e.g.: `libGL error: unable to load driver: i965_dri.so`)
4. Run the program again with strace:
   
   ```
   LD_LIBRARY_PATH=~/.nix_libs strace openscad 2>&1 | less -S
   ```
   
   and search the output for the error-message and the missing library or the fatal ENOENT.
5. Make sure that this missing library can be found by copying it into ~/.nix_libs (or a subdirectory) and patchelf-ing it (see step 1).
6. Go to step 2.

By the way, glxinfo still aborts with `glxinfo: : ATUSHûHìH-Ó : Error 18644416` (same for glxgears), but OpenSCAD and OpenArena work.
