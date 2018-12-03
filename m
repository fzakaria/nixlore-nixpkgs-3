From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 23:20:54 +0000
Message-ID: <51297.c443908590@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443908590
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd /nix/store/dh12k1y0067diql9wc7d7cc4c07i82mn-mythes-1.2.4/lib/libmythes-1.2.so
linux-vdso.so.1 (0x00007ffe87abc000)
libstdc++.so.6 => /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/../lib64/libstdc++.so.6 (0x00007fce55988000)
libm.so.6 => /nix/store/mrfcv8ipiksfdrx3xq7dvcrzgg2jdfsw-glibc-2.27/lib/libm.so.6 (0x00007fce555f3000)
libc.so.6 => /nix/store/mrfcv8ipiksfdrx3xq7dvcrzgg2jdfsw-glibc-2.27/lib/libc.so.6 (0x00007fce5523f000)
libgcc_s.so.1 => /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007fce55027000)
/nix/store/mrfcv8ipiksfdrx3xq7dvcrzgg2jdfsw-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fce55f13000)
```

so `libmythes` doesn't link to ncurses. Only the test programs do.
