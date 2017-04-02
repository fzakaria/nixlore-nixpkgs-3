From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Sun, 02 Apr 2017 15:57:51 +0000
Message-ID: <23034.c290995343@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-290995343
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the TF2 crash, and got the stack trace:

```
#0  0xf7e20a75 in OPENSSL_ia32_cpuid ()
   from /nix/store/92h2cfh4rah4cd2fq98xsb1crnjc3apf-openssl-1.0.2k/lib/libcrypto.so
#1  0xee9ccd31 in OPENSSL_cpuid_setup ()
   from /home/david/.local/share/Steam/steamapps/common/Team Fortress 2/bin/engine.so
#2  0xee21dde8 in _DYNAMIC () from /steamrt/i386/lib/libopenal.so.1
#3  0xee1a5ada in alc_init () from /steamrt/i386/lib/libopenal.so.1
#4  0xf7fe8e81 in call_init.part () from /lib/ld-linux.so.2
#5  0xf7fe8fee in _dl_init () from /lib/ld-linux.so.2
#6  0xf7fed1b7 in dl_open_worker () from /lib/ld-linux.so.2
#7  0xf7ca6324 in _dl_catch_error () from /usr/lib32/libc.so.6
#8  0xf7fec972 in _dl_open () from /lib/ld-linux.so.2
#9  0xf7d5ec37 in dlopen_doit () from /usr/lib32/libdl.so.2
#10 0xf7ca6324 in _dl_catch_error () from /usr/lib32/libc.so.6
#11 0xf7d5f332 in _dlerror_run () from /usr/lib32/libdl.so.2
#12 0xf7d5ecce in dlopen@@GLIBC_2.1 () from /usr/lib32/libdl.so.2
#13 0xf5973729 in ?? ()
   from /home/david/.local/share/Steam/steamapps/common/Team Fortress 2/bin/filesystem_stdio.so
#14 0xf59738bd in ?? ()
   from /home/david/.local/share/Steam/steamapps/common/Team Fortress 2/bin/filesystem_stdio.so
#15 0xf5939563 in ?? ()
   from /home/david/.local/share/Steam/steamapps/common/Team Fortress 2/bin/filesystem_stdio.so
#16 0xf64baf5b in ?? () from bin/launcher.so
#17 0xf64bbbe6 in ?? () from bin/launcher.so
#18 0xf64bbe16 in ?? () from bin/launcher.so
#19 0xf649a150 in ?? () from bin/launcher.so
#20 0xf64bb75e in ?? () from bin/launcher.so
#21 0xf64bba18 in ?? () from bin/launcher.so
#22 0xf64bba30 in ?? () from bin/launcher.so
#23 0xf649b8b4 in LauncherMain () from bin/launcher.so
#24 0x0804877b in main ()
```
