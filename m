From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Mon, 27 Jul 2015 21:07:09 +0000
Message-ID: <9003.c125342599@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125342599
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the new log output:

```
$ steam
ERROR: ld.so: object '/lib32/libpulse.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
[...]
cp: reguläre Datei „/home/jascha/.local/share/Steam/bootstrap.tar.xz“ kann nicht angelegt werden: Permission denied
ERROR: ld.so: object '/lib32/libpulse.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/lib32/libasound.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
[...]
ERROR: ld.so: object '/lib32/libasound.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
STEAM_RUNTIME is enabled automatically
ERROR: ld.so: object '/lib32/libpulse.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
[...]
ERROR: ld.so: object '/lib64/libasound.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
Installing breakpad exception handler for appid(steam)/version(0_client)
libGL: OpenDriver: trying /run/opengl-driver-32/lib/dri/tls/radeonsi_dri.so
libGL: OpenDriver: trying /run/opengl-driver-32/lib/dri/radeonsi_dri.so
libGL: dlopen /run/opengl-driver-32/lib/dri/radeonsi_dri.so failed (/run/opengl-driver-32/lib/dri/radeonsi_dri.so: cannot open shared object file: No such file or directory)
libGL error: unable to load driver: radeonsi_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: radeonsi
libGL: OpenDriver: trying /run/opengl-driver-32/lib/dri/tls/swrast_dri.so
libGL: OpenDriver: trying /run/opengl-driver-32/lib/dri/swrast_dri.so
libGL: dlopen /run/opengl-driver-32/lib/dri/swrast_dri.so failed (/run/opengl-driver-32/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory)
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
^C
```

For whatever reason steam thinks my machine is 32bit. The `/run/opengl-driver-32` directory doesn't exist. Only the `/run/opengl-driver/` one
