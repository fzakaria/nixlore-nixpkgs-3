From: "RazYang" <RazYang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc.static breaks gcc
Date: Thu, 06 Jun 2024 07:48:09 +0000
Message-ID: <59267.c2151624886@nixpkgs.nixlore.dev>
In-Reply-To: <59267@nixpkgs.nixlore.dev>
References: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267#issuecomment-2151624886
X-GitHub-Login: RazYang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. The difference between `[ glibc.static glibc ]` and `[glibc glibc.static]` cause the order of `-L/nix/store/*/lib`  reversed. It's euqal to below:
```
$ gcc check.c -o check -L/nix/store/{glibc_path}/lib -L/nix/store/${glibc_static_path}/lib

$ ./check
```
```
$ gcc check.c -o check -L/nix/store/${glibc_static_path}/lib -L/nix/store/{glibc_path}/lib

$ ./check
[1]    847400 segmentation fault  ./check
```

However, same error occur when I just leave glibc.static alone,:
```
$ gcc check.c -o check -L/nix/store/${glibc_static_path}/lib

$ ./check
[1]    847559 segmentation fault  ./check
```
