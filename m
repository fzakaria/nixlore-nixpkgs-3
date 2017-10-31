From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 31 Oct 2017 11:39:58 +0000
Message-ID: <9415.c340737101@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-340737101
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to get libcapsule working: https://github.com/dezgeg/libcapsule https://github.com/dezgeg/nixpkgs/tree/libcapsule. So far it compiles a libGL stub successfully but glxinfo crashes somewhere in the dynamic linker during the very first call it does (`glXChooseVisual`)...
````
#0  0x00007ffff7debea0 in add_to_global () from /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/ld-linux-x86-64.so.2
#1  0x00007ffff7decec4 in dl_open_worker () from /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7598001 in _dl_catch_error () from /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libc.so.6
#3  0x00007ffff7dec107 in _dl_open () from /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/ld-linux-x86-64.so.2
#4  0x00007ffff4fb8f66 in dlopen_doit ()
#5  0x00007ffff5d08001 in _dl_catch_error ()
#6  0x00007ffff4fb9569 in _dlerror_run ()
#7  0x00007ffff4fb8ff1 in dlopen@@GLIBC_2.2.5 ()
#8  0x00007ffff2e68778 in driOpenDriver ()
#9  0x00007ffff2e6f6bb in dri3_create_screen ()
#10 0x00007ffff2e43709 in __glXInitialize ()
#11 0x00007ffff2e3f91b in GetGLXPrivScreenConfig.part.2 ()
#12 0x00007ffff2e3fa83 in glXChooseVisual ()
#13 0x0000000000404148 in mesa_hack (dpy=0x7ffff7eed010, scrnum=0) at glxinfo.c:1168
#14 0x0000000000404417 in main (argc=1, argv=0x7fffffffb2e8) at glxinfo.c:1257
````
