From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL closure size increase
Date: Wed, 22 Aug 2018 10:57:55 +0000
Message-ID: <45460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45460
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The closure size of `openssl` has increased from 79 MiB in NixOS 18.03 to 451 MiB on master. This appears to be due to the fact that `libcrypto.so` now has a reference to `gcc-wrapper`, which in turn pulls in `binutils` and `glibc.dev`:

```
$ nix why-depends -f . openssl glibc.dev
/nix/store/gmw7hcg1zjqzlbhwx89ldfb477jb4hi0-openssl-1.0.2p-bin
╚═══bin/c_rehash: … values...my $dir = "/nix/store/clp002qa61cjy9ab0zaasb9w97p4yyk2-openssl-1.0.2p/etc/ssl";.my $pr…
    => /nix/store/clp002qa61cjy9ab0zaasb9w97p4yyk2-openssl-1.0.2p
    ╚═══lib/libcrypto.so.1.0.0: …...........compiler: /nix/store/9z650yzczx5zyhcw5n36ya6x4jq436mr-gcc-wrapper-7.3.0/bin/gcc -I. -…
        => /nix/store/9z650yzczx5zyhcw5n36ya6x4jq436mr-gcc-wrapper-7.3.0
        ╚═══nix-support/libc-cflags: …2.27/lib/ -idirafter /nix/store/i4n918fnq0wgryan523pfbdck57fpqzc-glibc-2.27-dev/include -idiraft…
            => /nix/store/i4n918fnq0wgryan523pfbdck57fpqzc-glibc-2.27-dev
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45460
