From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: init at 2016-07-26
Date: Wed, 27 Jul 2016 22:13:22 +0000
Message-ID: <17313.c235737953@nixpkgs.nixlore.dev>
In-Reply-To: <17313@nixpkgs.nixlore.dev>
References: <17313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17313#issuecomment-235737953
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in NixOS,

```
$ ldd =kak
        linux-vdso.so.1 (0x00007ffd5c5e9000)
        libncursesw.so.6 => /nix/store/c4j8zr7dlbs6wq5japmg3ms79w1yavgr-ncurses-6.0/lib/libncursesw.so.6 (0x00007fafb2f6d000)
        libboost_regex.so.1.60.0 => /nix/store/ri7fh5iyl2drsisys4kbw60lp5jh2hcq-boost-1.60.0/lib/libboost_regex.so.1.60.0 (0x00007fafb2c54000)
        libstdc++.so.6 => /nix/store/254i6ng5nq7gkjqrc5jjdx9pvzcgqvws-gcc-5.4.0-lib/lib/libstdc++.so.6 (0x00007fafb28da000)
        libm.so.6 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/libm.so.6 (0x00007fafb25d5000)
        libgcc_s.so.1 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/libgcc_s.so.1 (0x00007fafb23bf000)
        libc.so.6 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/libc.so.6 (0x00007fafb201e000)
        libicudata.so.56 => /nix/store/c722ss9izf5441h3vvmdixhp19msk23s-icu4c-56.1/lib/libicudata.so.56 (0x00007fafb063b000)
        libicui18n.so.56 => /nix/store/c722ss9izf5441h3vvmdixhp19msk23s-icu4c-56.1/lib/libicui18n.so.56 (0x00007fafb01ca000)
        libicuuc.so.56 => /nix/store/c722ss9izf5441h3vvmdixhp19msk23s-icu4c-56.1/lib/libicuuc.so.56 (0x00007fafafe38000)
        librt.so.1 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/librt.so.1 (0x00007fafafc30000)
        libpthread.so.0 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/libpthread.so.0 (0x00007fafafa13000)
        /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/ld-linux-x86-64.so.2 (0x00007fafb31e2000)
        libdl.so.2 => /nix/store/dad9vxniabwzidvvxfsfj6vb0xncsbbb-glibc-2.23/lib/libdl.so.2 (0x00007fafaf80f000)
```

I am not sure why `boost_regex-mt` is looked for in OSX.  I will disable OSX build.
