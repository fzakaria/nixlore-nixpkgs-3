From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim crashes with glibc relocation error
Date: Sun, 11 Mar 2018 16:00:53 +0000
Message-ID: <36791.c372126180@nixpkgs.nixlore.dev>
In-Reply-To: <36791@nixpkgs.nixlore.dev>
References: <36791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36791#issuecomment-372126180
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely unstable isn't still using glibc 2.25?? Try updating your channel?

```console
$ nix run -f channel:nixos-unstable vim -c sh -c 'command -v vim; ldd $(command -v vim)'
/nix/store/m16yg0mdipp48mk0bia19xnk4wyqa9x7-vim-8.0.1451/bin/vim
	linux-vdso.so.1 (0x00007ffdd5564000)
	libm.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libm.so.6 (0x00007f4333685000)
	libncursesw.so.6 => /nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib/libncursesw.so.6 (0x00007f4333418000)
	libdl.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2 (0x00007f4333214000)
	libc.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6 (0x00007f4332e62000)
	/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib64/ld-linux-x86-64.so.2 (0x00007f43339d1000)
```

Any idea where 2.25 is coming from? Your LD_LIBRARY_PATH, maybe?
