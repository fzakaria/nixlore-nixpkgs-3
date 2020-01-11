From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undefined symbol: xmemdup
Date: Sat, 11 Jan 2020 10:29:51 +0000
Message-ID: <76927.c573304186@nixpkgs.nixlore.dev>
In-Reply-To: <76927@nixpkgs.nixlore.dev>
References: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927#issuecomment-573304186
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnustep.base` indeed tries to use clang:

```
configure:4149: checking for gcc
configure:4176: result: clang
configure:4405: checking for C compiler version
configure:4414: clang --version >&5
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/50w29ymhbg9bj5xwwac4dcg0r2pjbyra-clang-7.1.0/bin
configure:4425: $? = 0
configure:4414: clang -v >&5
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/50w29ymhbg9bj5xwwac4dcg0r2pjbyra-clang-7.1.0/bin
configure:4425: $? = 0
configure:4414: clang -V >&5
clang-7: error: unsupported option '-V -B/nix/store/hbws34yvfjqmawcc1g2q94gig0lh1vsw-clang-7.1.0-lib/lib'
clang-7: error: no input files
configure:4425: $? = 1
configure:4414: clang -qversion >&5
clang-7: error: unknown argument '-qversion', did you mean '--version'?
clang-7: error: no input files
configure:4425: $? = 1
configure:4445: checking whether the C compiler works
configure:4467: clang   -I/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/local/include -I/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/local/include -I/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/include  -L/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/local/lib -L/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/local/lib -L/nix/store/d416yl3g81cfp4s40sgzy5i4vkqc2ikb-gnustep-make-2.7.0/lib conftest.c  >&5
/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ld: symbol lookup error: /nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ld: undefined symbol: xmemdup
clang-7: error: unable to execute command: No such file or directory
clang-7: error: linker command failed due to signal (use -v to see invocation)
configure:4471: $? = 255
configure:4509: result: no
```

I don't really understand why, but if it's not really easily fixable, it probably shouldn't block channel advancement.
