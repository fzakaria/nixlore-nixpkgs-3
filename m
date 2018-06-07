From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Thu, 07 Jun 2018 01:48:42 +0000
Message-ID: <41589.c395266816@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395266816
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like nix-env -iA clang (it installs clang-wrapper-5.0.2 right now) to install a clang compiler that can be used outside of nixpkgs.

That shouldn't be too hard if it's not being used anywhere else. Just set:

```
clang = llvmPackages.clang.cc;
```

and you should get the "unwrapped" version. We will probably need to refactor things for this to work but I agree with it & I think that that's what most users would expect. Of course it won't pick up your dependencies correctly (NIX_CFLAGS_COMPILE will be broken).
