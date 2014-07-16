From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC Static linking does not work
Date: Wed, 16 Jul 2014 07:41:59 +0000
Message-ID: <3193.c49133341@nixpkgs.nixlore.dev>
In-Reply-To: <3193@nixpkgs.nixlore.dev>
References: <3193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3193#issuecomment-49133341
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to a stackoverflow commenter, staticly linked programs are much less portable (is this true?)

http://stackoverflow.com/questions/8657908/deploying-yesod-to-heroku-cant-build-statically#answer-8658468

So would it be better for a program that does something like the following:

``` shell
[cody@cody-nixos:~]$ ldd hello
    linux-vdso.so.1 (0x00007fffde5fb000)
    libgmp.so.10 => /nix/store/rgm3f9ih66b9b726kf1n1g4xx0gnv3rq-gmp-5.1.3/lib/libgmp.so.10 (0x00007f152fea5000)
    libm.so.6 => /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/libm.so.6 (0x00007f152fba4000)
    librt.so.1 => /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/librt.so.1 (0x00007f152f99c000)
    libdl.so.2 => /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/libdl.so.2 (0x00007f152f798000)
    libc.so.6 => /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/libc.so.6 (0x00007f152f3eb000)
    libpthread.so.0 => /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/libpthread.so.0 (0x00007f152f1cd000)
    /nix/store/94n64qy99ja0vgbkf675nyk39g9b978n-glibc-2.19/lib/ld-linux-x86-64.so.2 (0x00007f1530128000)
[cody@cody-nixos:~]$ patchfor ubuntu hello
Patched hello to work on ubuntu
[cody@cody-nixos:~]$ ldd hello
    linux-vdso.so.1 =>  (0x00007fffbebfe000)
    libgmp.so.10 => /usr/lib/x86_64-linux-gnu/libgmp.so.10 (0x00007f27db51c000)
    libffi.so.6 => /usr/lib/x86_64-linux-gnu/libffi.so.6 (0x00007f27db314000)
    libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f27db00d000)
    librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007f27dae05000)
    libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007f27dac01000)
    libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f27da83a000)
    libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007f27da61c000)
    /lib64/ld-linux-x86-64.so.2 (0x00007f27db79a000)
```

Hm, notice the nix example doesn't have libffi.
