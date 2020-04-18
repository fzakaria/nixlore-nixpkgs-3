From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Sat, 18 Apr 2020 01:04:07 +0000
Message-ID: <83888.c615527679@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-615527679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There still seems to be a small issue that prevents pkgs.blas from building correctly. The build outputs _a lot_ of newlines and then fails:

```
  /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup: line 1323: /nix/store/25z7s08mnmgwh7l4nvn2ax7h2xq51x4n-blas-3-dev/lib/pkgconfig/blas.pc: No such file or directory
```
