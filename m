From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 22 May 2019 20:31:03 +0000
Message-ID: <9415.c494960213@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-494960213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a lot of trouble getting https://github.com/guibou/nixGL to work on my laptop. That's probably because I don't understand my particular cocktail of graphic drivers very well, but then again I don't think most people do. So I spent a couple days coming up with a simpler solution. Because I don't have other hardware to test on, I'd love to know if this works or doesn't work for anyone else.

----

tl;dr Use libGL indirect rendering through GLX. For why, see note [1] below.

**Step 1**: Enable indirect glx on an X server *not installed by nix* (e.g. for Linux, the one installed by default on your host) by running it with the command line option `+iglx`. 

+ Linux + lightdm (and reboot to restart X): [do this](https://askubuntu.com/a/747088).
+ Linux + anything else (e.g. gdm, kde), [unfortunately this is easiest](https://unix.stackexchange.com/a/393326).
+ macOS + XQuartz: [do this](https://unix.stackexchange.com/a/393326).

**Step 2**: Modern libGL binaries that don't find a graphics driver for direct rendering (e.g. XXX_nvidia.so.0) look for libGLX_indirect.so.0. Make a libGLX_indirect.so.0 symlink that points to libGLX_mesa.so.0 [2]. Then set LD_LIBRARY_PATH to include your libGLX_indirect.so.0 so your libGL dependent binary finds it:

```
$ nix-shell -p mesa glxinfo

[nix-shell:~]$ find /nix/store -name libGLX_mesa.so.0
/nix/store/bmydwxd7b21315n61fzfzzar6vsafjwn-mesa-noglu-18.3.4-drivers/lib/libGLX_mesa.so.0

[nix-shell:~]$ mkdir libindirect (could be named anything)
[nix-shell:~]$ ln -s /nix/store/bmydwxd7b21315n61fzfzzar6vsafjwn-mesa-noglu-18.3.4-drivers/lib/libGLX_mesa.so.0 libindirect/libGLX_indirect.so.0
[nix-shell:~]$ ls -l libindirect/libGLX_indirect.so.0
libindirect/libGLX_indirect.so.0 -> /nix/store/bmydwxd7b21315n61fzfzzar6vsafjwn-mesa-noglu-18.3.4-drivers/lib/libGLX_mesa.so.0

[nix-shell:~]$ export LD_LIBRARY_PATH=$(pwd)/libindirect:$LD_LIBRARY_PATH
```

**Step 3**: Then run an application linked with nix libGL:

```
[nix-shell:~]$ glxinfo | head
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
name of display: :0
display: :0  screen: 0
direct rendering: No (LIBGL_ALWAYS_INDIRECT set)
server glx vendor string: NVIDIA Corporation
server glx version string: 1.4
server glx extensions:
    GLX_ARB_context_flush_control, GLX_ARB_create_context, 
    GLX_ARB_create_context_profile, GLX_ARB_create_context_robustness, 
    GLX_ARB_fbconfig_float, GLX_ARB_multisample, GLX_EXT_buffer_age, 
    GLX_EXT_create_context_es2_profile, GLX_EXT_create_context_es_profile, 
```

**Step 4**: (optional) To get rid of "libGL error: failed to load driver: swrast" related errors:

```
[nix-shell:~]$ export LIBGL_ALWAYS_INDIRECT=1

[nix-shell:~]$ glxinfo | head
name of display: :0
display: :0  screen: 0
direct rendering: No (LIBGL_ALWAYS_INDIRECT set)
server glx vendor string: NVIDIA Corporation
server glx version string: 1.4
server glx extensions:
    GLX_ARB_context_flush_control, GLX_ARB_create_context, 
    GLX_ARB_create_context_profile, GLX_ARB_create_context_robustness, 
    GLX_ARB_fbconfig_float, GLX_ARB_multisample, GLX_EXT_buffer_age, 
    GLX_EXT_create_context_es2_profile, GLX_EXT_create_context_es_profile, 
```

Notice "direct rendering: No" in the output of `glxinfo`. That means that you're using indirect gl rendering contexts. If you install glxinfo from your non-nix package manager (e.g. apt, yum) and run it directly on your host, you should see that change to "direct rendering: Yes".

----

[1] This approach is based on what you'd do if you wanted HW acceleration from a GPU on a remote machine (send rendering requests over the network to the machine with the GPU you want to use). Except in this case you don't go over the network, you just redirect to localhost. If you think about the nix store like a root filesystem on a machine without a GPU --- lacking host-specific graphics drivers, etc --- then I think this makes a lot of sense. Basically it's one level of indirection through an X server to deal with variation in host graphics drivers.

[2] I'll be honest, I'm not a graphics person. So I don't fully understand how generic libGLX_mesa.so.0 is. If it is acting as a generic X client, then I think this solution is host independent. If libGLX_mesa.so.0 is doing something else (and I'm just getting lucky with my setup), then this probably won't work for everyone. Please give it a try and let me know if it works for you --- or provide more info on the limitations of mesa.

[3] Performance: Any sort of indirection has an overhead, so this won't perform the same as direct rendering. There was no noticeable lag with a simple program like glxgears, nor with QtCreator and a simple Qt program. I didn't test games, but if using a local pipe is too slow (I believe that's the default), [there's a shared memory extension you can add to most X servers](https://www.x.org/releases/X11R7.7/doc/xextproto/shm.html).

[4] Is this stable? Wayland claims to not support indirect contexts, [but for backwards compatibility Wayland has XWayland](https://wayland.freedesktop.org/xserver.html) which does. And generally speaking, [indirect rendering is such a useful feature](https://www.phoronix.com/scan.php?page=news_item&px=Xorg-IGLX-Potential-Bye-Bye) that I don't see it disappearing any time soon.

@guibou, @vcunat, @joepie91, @deepfire, @ttuegel --- I'd be interested to know how you feel about this workaround and if it could be made more generic (minus the host X server configuration of course).
