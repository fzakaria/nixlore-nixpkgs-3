From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Spreadsheet crashes while try to set border to cell(s)
Date: Sat, 02 Jan 2016 19:26:19 +0000
Message-ID: <12069.c168421270@nixpkgs.nixlore.dev>
In-Reply-To: <12069@nixpkgs.nixlore.dev>
References: <12069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12069#issuecomment-168421270
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (gdb) backtrace 
> #0  0x00007f160f220cc8 in pthread_cond_timedwait@@GLIBC_2.3.2 () from /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libpthread.so.0
> #1  0x00007f16106c013e in osl_waitCondition () from /nix/store/jd0ddqiaby37v367vfq0smrj2d311hd2-libreoffice-5.0.1.2/lib/libreoffice/program/libuno_sal.so.3
> #2  0x00007f16106c79a8 in osl_joinProcessWithTimeout () from /nix/store/jd0ddqiaby37v367vfq0smrj2d311hd2-libreoffice-5.0.1.2/lib/libreoffice/program/libuno_sal.so.3
> #3  0x0000000000406257 in sal_main_with_args ()
> #4  0x00000000004033ca in main ()

This is the segfault backtrace for setting the border? I hoped there 
would be more hints about what went wrong…

> I am not guru, but can suggest to you get binded libraries by gdb:
> 
> $ soffice --calc &
> [1] 10190
> $ gdb --pid=10190

```
strace -f -s 9999 -o /tmp/log /nix/store/jd0ddqiaby37v367vfq0smrj2d311hd2-libreoffice-5.0.1.2/bin/scalc
```

I can see very well that 

``` /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libc.so.6```
gets opened, yes.

Still doesn't change the behaviour.

>About the video driver...May be it's idea..For example, now the Firefox has some artifacts on the toolbar icons. The web pages renders correctly as I see and other apps also correctly. I seen before like that when try to switch an acceleration(SNA) from UXA method on the other distros.
>
>Now SNA(i915) is enabled, so, I will try to switch to UXA.

I have SNA and i915. Not artifacts in Firefox, though.



```
