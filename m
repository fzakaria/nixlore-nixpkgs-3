From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 08:14:34 +0000
Message-ID: <86954.c633005439@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-633005439
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy also fails, but with "ELF load command address/offset not properly aligned". Too much stripped? https://hydra.nixos.org/build/118901023
```
$ ldd /nix/store/riqyzfjpskh0qf46f5fjc8ldqbp8aj85-python3.7-numpy-1.18.4/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-x86_64-linux-gnu.so 
/nix/store/riqyzfjpskh0qf46f5fjc8ldqbp8aj85-python3.7-numpy-1.18.4/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-x86_64-linux-gnu.so: error while loading shared libraries: liblapack.so.3: ELF load command address/offset not properly aligned
```

Reverting numpy to 1.18.3 did not fix it.
