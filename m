From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 3.5 incompatible with GHC
Date: Thu, 05 Feb 2015 12:37:41 +0000
Message-ID: <6169.c73039498@nixpkgs.nixlore.dev>
In-Reply-To: <6169@nixpkgs.nixlore.dev>
References: <6169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6169#issuecomment-73039498
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems easiest to do something like define `llvm = llvm_34;` in the shared scope of haskell packages. It's just about changing this bit isn't it?

```
  haskell = let pkgs_       = pkgs // { gmp = gmp.override { withStatic = true; }; };
```
