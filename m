From: "char16t" <char16t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.9.5 -> 1.9.7
Date: Fri, 21 Jul 2017 17:46:55 +0000
Message-ID: <27293.c317067337@nixpkgs.nixlore.dev>
In-Reply-To: <27293@nixpkgs.nixlore.dev>
References: <27293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27293#issuecomment-317067337
X-GitHub-Login: char16t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed! And `vagrant {up,ssh,halt}` works

```
[valeriy@nixos:/nix/store/xrcw6qnlbai5x438p6xpnnf6j3h7z4cd-vagrant-1.9.7/opt/vagrant]$ ldd ./embedded/gems/gems/ffi-1.9.18/ext/ffi_c/ffi_c.so
        linux-vdso.so.1 (0x00007ffea47b4000)
        libruby.so.2.3 => /nix/store/xrcw6qnlbai5x438p6xpnnf6j3h7z4cd-vagrant-1.9.7/opt/vagrant/embedded/lib/libruby.so.2.3 (0x00007fbcb623a000)
        libffi.so.6 => /nix/store/xrcw6qnlbai5x438p6xpnnf6j3h7z4cd-vagrant-1.9.7/opt/vagrant/embedded/lib/libffi.so.6 (0x00007fbcb6031000)
        libpthread.so.0 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libpthread.so.0 (0x00007fbcb5e13000)
        librt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/librt.so.1 (0x00007fbcb5c0b000)
        libdl.so.2 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libdl.so.2 (0x00007fbcb5a05000)
        libcrypt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libcrypt.so.1 (0x00007fbcb57ca000)
        libm.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libm.so.6 (0x00007fbcb54b7000)
        libc.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libc.so.6 (0x00007fbcb5118000)
        /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x000055684fb7e000)

```

But I hardcoded version in path `$out/opt/vagrant/embedded/gems/gems/ffi-1.9.18/ext/ffi_c/*.so*`. Maybe replace this path with something better?
