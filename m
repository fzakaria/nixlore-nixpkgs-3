From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dmtcp is broken
Date: Tue, 19 Sep 2017 11:26:32 +0000
Message-ID: <29565.c330510055@nixpkgs.nixlore.dev>
In-Reply-To: <29565@nixpkgs.nixlore.dev>
References: <29565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29565#issuecomment-330510055
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating, but this looks like an upstream bug not calling sprintf correctly and buffer overflowing, caught by our compiler hardening:
```
*** buffer overflow detected ***: ./result/bin/dmtcp_launch terminated
======= Backtrace: =========
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(+0x711e6)[0x7f5ab334d1e6]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(__fortify_fail+0x37)[0x7f5ab33d4f47]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(+0xf70b0)[0x7f5ab33d30b0]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(+0xf6619)[0x7f5ab33d2619]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(_IO_default_xsputn+0xab)[0x7f5ab33511bb]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(_IO_vfprintf+0xfe)[0x7f5ab33239be]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(__vsprintf_chk+0x8c)[0x7f5ab33d26ac]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(__sprintf_chk+0x7d)[0x7f5ab33d25fd]
./result/bin/dmtcp_launch[0x419826]
./result/bin/dmtcp_launch[0x4056ae]
/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6(__libc_start_main+0xf0)[0x7f5ab32fc560]
./result/bin/dmtcp_launch[0x40723a]
```

I'm debugging this further and see if I can patch this right away and deliver this upstream, too.
