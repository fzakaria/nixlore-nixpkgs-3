From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 12.16-1860 -> 40.0.2308.81
Date: Tue, 18 Oct 2016 13:17:54 +0000
Message-ID: <19646.c254504503@nixpkgs.nixlore.dev>
In-Reply-To: <19646@nixpkgs.nixlore.dev>
References: <19646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19646#issuecomment-254504503
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the patchelf needs to comeback, among other things. When you run `ldd` against `bin/opera` it should only report libraries in the /nix/store. It sounds like it is linked to a libc not on NixOS. When you fix the libc reference, `ldd` will report info.

Example:

```
$ ldd /nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash
    linux-vdso.so.1 (0x00007ffe96fc4000)
    libdl.so.2 => /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib/libdl.so.2 (0x00007f684126c000)
    libc.so.6 => /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib/libc.so.6 (0x00007f6840ece000)
    /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib/ld-linux-x86-64.so.2 (0x00007f6841470000)
```

```
$ ldd /nix/store/l5by680z5k4871iwmif91ndjnqhmlkyb-opera-40.0.2308.81/bin/opera
/nix/store/321k7mdjv4fwf1rfss1r7nayni18iqaw-glibc-2.24-bin/bin/ldd: line 117: /nix/store/l5by680z5k4871iwmif91ndjnqhmlkyb-opera-40.0.2308.81/bin/opera: No such file or directory
```
