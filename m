From: "AbigailBuccaneer" <AbigailBuccaneer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bear: generated compile_commands.json is polluted by compiler wrapper machinery
Date: Tue, 01 Nov 2016 14:24:42 +0000
Message-ID: <20056.c257579299@nixpkgs.nixlore.dev>
In-Reply-To: <20056@nixpkgs.nixlore.dev>
References: <20056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20056#issuecomment-257579299
X-GitHub-Login: AbigailBuccaneer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is understandable: `bear` notices that the wrapper is being called and records it, and then notices that the wrapper is calling the actual compiler and records that. `bear -vv` confirms it:

```
$ bear -vv make
...
bear: format this command: ['/nix/store/9k8fjm8zs3qnbri9fij7l36rkfks6kd0-gcc-wrapper-5.4.0/bin/g++', 'CMakeFiles/bear_test.dir/test.cpp.o', '-o', 'bear_test', '-rdynamic']
bear: format this command: ['/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/bin/g++', '-Wl,-dynamic-linker', '-Wl,/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24/lib/ld-linux-x86-64.so.2', 'CMakeFiles/bear_test.dir/test.cpp.o', '-o', 'bear_test', '-rdynamic', '-B/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib/lib', '-B/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24/lib/', '-idirafter', '/nix/store/s222vly64qrr3l4mqm6n3fsrkprhrnmm-glibc-2.24-dev/include', '-idirafter', '/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include-fixed', '-B/nix/store/9k8fjm8zs3qnbri9fij7l36rkfks6kd0-gcc-wrapper-5.4.0/bin/', '-O2', '-D_FORTIFY_SOURCE=2', '-fstack-protector-strong', '--param', 'ssp-buffer-size=4', '-fPIC', '-fno-strict-overflow', '-Wformat', '-Wformat-security', '-Werror=format-security', '-z', 'relro', '-z', 'now', '-Wl,-rpath', '-Wl,/nix/store/vhhygpc95apy9s3ng6xz37n2kv1czi8q-shell/lib64', '-Wl,-rpath', '-Wl,/nix/store/vhhygpc95apy9s3ng6xz37n2kv1czi8q-shell/lib', '-L/nix/store/lcnm0g7i7wq8zi525lhrxgwbqvd28zy9-bear-2.2.0/lib', '-L/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24/lib', '-L/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib/lib']
...
```

My feeling is that it should only output the actual compiler call, rather than the only the wrapper compiler call, as that's the only one that actually captures all the flags (even if it is a little weird).
