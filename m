From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang: No easy way to get correct command line arguments as there is for clang.
Date: Mon, 18 Jan 2016 17:56:43 +0000
Message-ID: <12453.c172606708@nixpkgs.nixlore.dev>
In-Reply-To: <12453@nixpkgs.nixlore.dev>
References: <12453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12453#issuecomment-172606708
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not this?

```
$ clang --print-search-dirs
programs: =/nix/store/xscs9w0zsji4mdxdx9y2q71rschwbig2-clang-3.7.0/bin:/nix/store/rpdv6pi9z5dq7mcfh3rsavx0aixvcgl1-gcc-4.9.3/lib64/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../x86_64-unknown-linux-gnu/bin
libraries: =/nix/store/xscs9w0zsji4mdxdx9y2q71rschwbig2-clang-3.7.0/bin/../lib/clang/3.7.0:/nix/store/rpdv6pi9z5dq7mcfh3rsavx0aixvcgl1-gcc-4.9.3/lib64/gcc/x86_64-unknown-linux-gnu/4.9.3:/nix/store/rpdv6pi9z5dq7mcfh3rsavx0aixvcgl1-gcc-4.9.3/lib64/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../lib64:/nix/store/rpdv6pi9z5dq7mcfh3rsavx0aixvcgl1-gcc-4.9.3/lib64/gcc/x86_64-unknown-linux-gnu/4.9.3/../../..:/nix/store/xscs9w0zsji4mdxdx9y2q71rschwbig2-clang-3.7.0/bin/../lib
```
