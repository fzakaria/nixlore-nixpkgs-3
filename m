From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: reduce the closure size when using the executable
Date: Thu, 20 Feb 2020 15:18:16 +0000
Message-ID: <80644.c589109334@nixpkgs.nixlore.dev>
In-Reply-To: <80644@nixpkgs.nixlore.dev>
References: <80644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80644#issuecomment-589109334
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any improvement when following this PR. The size is the same.

```
(this-branch) $ nix path-info -rSh $(nix-build -A niv.bin --no-out-link) | sort -hk2
/nix/store/mxaxvp33wg9sim8qh2kkw041v492bvxj-libunistring-0.9.10    1.6M
/nix/store/hjng28vbd73qq9iz9j8r397x19aa8fp9-libidn2-2.3.0          1.8M
/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30            31.4M
/nix/store/9fg34dq7x05ydjslihy1hdjx2h6dv0am-zlib-1.2.11           31.5M
/nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3            31.5M
/nix/store/ikp2dbb5cwvr41yvx5anq8cf8ddifz12-gcc-9.2.0-lib         37.4M
/nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gmp-6.2.0             38.1M
/nix/store/50ydwsflrs3kpi4482c5nhkmc59vzc7i-niv-0.2.13-bin        43.7M
```

```
(master) $  nix path-info -rSh $(nix-build -A niv.bin --no-out-link) | sort -hk2
/nix/store/mxaxvp33wg9sim8qh2kkw041v492bvxj-libunistring-0.9.10    1.6M
/nix/store/hjng28vbd73qq9iz9j8r397x19aa8fp9-libidn2-2.3.0          1.8M
/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30            31.4M
/nix/store/9fg34dq7x05ydjslihy1hdjx2h6dv0am-zlib-1.2.11           31.5M
/nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3            31.5M
/nix/store/ikp2dbb5cwvr41yvx5anq8cf8ddifz12-gcc-9.2.0-lib         37.4M
/nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gmp-6.2.0             38.1M
/nix/store/8c7y6v1s5b0x0i7irnfi6q7xgsylzfpx-niv-0.2.13-bin        43.7M
