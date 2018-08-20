From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 17:18:55 +0000
Message-ID: <45340.c414394925@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#issuecomment-414394925
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for the 128-bit float, I'd add 
```nix
(lib.optional
  (let tp = targetPlatform; in tp.isPower && tp.libc == "glibc" && tp.is64bit && tp.isLittleEndian)
  "--with-long-double-128")
```
the the concatentated list in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/common/platform-flags.nix#L12

For `--enable-softfloat`, I'd need to know what that is used for. That is a multilib flag, and our wrapper scripts don't really play well with multilib. [I am working on packaging the GCC runtime libraries separately for a "nix-driven multilib", side-stepping this restriction.] So I think it be better to use `--with-float` and friends to force float support one way or the other, if possible.
