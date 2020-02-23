From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Sun, 23 Feb 2020 21:45:47 +0000
Message-ID: <75868.c590119930@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-590119930
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There you go:

```
   env LIBGL_DEBUG=verbose blender
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/jappie/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/jappie/.drirc: No such file or directory.
libGL: pci id for fd 9: 1002:67df, driver radeonsi
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/radeonsi_dri.so: /nix/store/516azh1zz5zql5xkyb066b3a3sibsvsd-libdrm-2.4.99/lib/libdrm_amdgpu.so.1: undefined symbol: drmSyncobjTimelineSignal
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/jappie/.drirc: No such file or directory.
libGL: pci id for fd 9: 1002:67df, driver radeonsi
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/radeonsi_dri.so: /nix/store/516azh1zz5zql5xkyb066b3a3sibsvsd-libdrm-2.4.99/lib/libdrm_amdgpu.so.1: undefined symbol: drmSyncobjTimelineSignal
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/swrast_dri.so: /nix/store/516azh1zz5zql5xkyb066b3a3sibsvsd-libdrm-2.4.99/lib/libdrm_amdgpu.so.1: undefined symbol: drmSyncobjTimelineSignal
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
Received X11 Error:
        error code:   2
        request code: 152
        minor code:   34
        error text:   BadValue (integer parameter out of range for operation)
Writing: /tmp/blender.crash.txt
[1]    6875 segmentation fault (core dumped)  env LIBGL_DEBUG=verbose blender
```

I'm not sure what it means
