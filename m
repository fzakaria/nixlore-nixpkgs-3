From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Mon, 15 Jun 2020 04:49:32 +0000
Message-ID: <86639.c643900466@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643900466
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MD5 hash of libcef.so is the same in both cases: `6acc3db46e8951bceaa21dba80194b87`
`file` versions are the same, although their magic file paths are different:
```
file-5.38
magic file from /nix/store/xgsfk0ld6w8w13qmcmlh8jbsi395n9gy-file-5.38/share/misc/magic
```

```
file-5.38
magic file from /etc/magic:/usr/share/misc/magic
```

Their binaries' MD5 hashes are also different.

I tried running `file -b` on libcef.so using the magic files from /nix/store: `-m /nix/store/xgsfk0ld6w8w13qmcmlh8jbsi395n9gy-file-5.38/share/misc/magic`. It didn't change the output:
```
ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, BuildID[sha1]=5229b493dda90f6790b0f97eca1ed3743c30d02f, not stripped
```

On the other hand, running the binary from /nix/store: `/nix/store/xgsfk0ld6w8w13qmcmlh8jbsi395n9gy-file-5.38/bin/file -b` prints
```
ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=5229b493dda90f6790b0f97eca1ed3743c30d02f, not stripped
```
