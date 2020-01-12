From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Sun, 12 Jan 2020 18:46:21 +0000
Message-ID: <74893.c573444982@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-573444982
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick scan of the libs reveals no broken RPaths, so we weren't relying on the patchelf helper for anything here:

```
λ brh nixpkgs →  ldd ./result/lib/*.so
        linux-vdso.so.1 (0x00007ffd981a9000)
        libpthread.so.0 => /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libpthread.so.0 (0x00007f8477bb7000)
        libdl.so.2 => /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libdl.so.2 (0x00007f8477bb2000)
        libstdc++.so.6 => /nix/store/faybw5875yia1sg36sv84gjvfrwn7q8f-gcc-9.2.0-lib/lib/libstdc++.so.6 (0x00007f84779d2000)
        libm.so.6 => /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libm.so.6 (0x00007f847783c000)
        libgomp.so.1 => /nix/store/faybw5875yia1sg36sv84gjvfrwn7q8f-gcc-9.2.0-lib/lib/libgomp.so.1 (0x00007f8477807000)
        libgcc_s.so.1 => /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libgcc_s.so.1 (0x00007f84775ef000)
        libc.so.6 => /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libc.so.6 (0x00007f8477439000)
        /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f8478c9f000)
```

I believe this should be good to go now . . . LMK @jonringer and thanks for all the help so far!
