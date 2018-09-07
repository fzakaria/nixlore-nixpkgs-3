From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Fri, 07 Sep 2018 06:49:59 +0000
Message-ID: <41589.c419340832@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-419340832
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this today too. I was expecting the following to show me the `ctime` file:
``` bash
ls -l $($(nix-store -r $(nix-instantiate --expr 'let pkgs = import <nixpkgs> {}; in pkgs.llvmPackages_6.libcxxStdenv.cc.cc') | head -1)/bin/clang++ -print-search-dirs | tail -1 | sed 's/libraries: =//')/include/ctime
```
However, `-print-search-dirs` reports that there is only one libraries path, and it only contains relatively few files in it.
