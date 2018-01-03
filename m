From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 15:19:42 +0000
Message-ID: <33369.c355037626@nixpkgs.nixlore.dev>
In-Reply-To: <33369@nixpkgs.nixlore.dev>
References: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369#issuecomment-355037626
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange.  Yes, I'd expect LLVM_5 to be in the cache!

Using each of the two git revisions shown in your nix-info results in the following paths for`llvm_5`:

* ade98dc442e:
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/ade98dc442e.tar.gz -A llvm_5
/nix/store/4ipg4jy2fiw1fiqrdxdm6vv59jlr1qj4-llvm-5.0.0
```

* 1bc288591ea :
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/1bc288591ea.tar.gz -A llvm_5
/nix/store/wdl31mxv2hqb5zkbfym7faqb2998d694-llvm-5.0.0
```

Both of which are in the binary cache (checked with some `nix copy` commands).

What's curious is neither of these have a deriver that matches the one for your failed build?

```
$ nix-store -q --deriver /nix/store/4ipg4jy2fiw1fiqrdxdm6vv59jlr1qj4-llvm-5.0.0
/nix/store/w53da9r8b0zk3c158w16x9xczml7b2f4-llvm-5.0.0.drv
$ nix-store -q --deriver /nix/store/wdl31mxv2hqb5zkbfym7faqb2998d694-llvm-5.0.0
/nix/store/s67d73ib98y43n2yahx0khd85zklq0jf-llvm-5.0.0.drv
```

And indeed your derivation (`/nix/store/s67d73ib98y43n2yahx0khd85zklq0jf-llvm-5.0.0.drv`) is not available (no build log).

Anyway what I'm getting at is:

* AFAICT something in your environment is causing `llvm_5` to evaluate to something that doesn't match `llvm_5` from either channel you're using... which is probably the same reason you're not getting a cached version.  Your instincts here are good! :)
* I notice sandbox is disabled. Enabling it won't change the problem mentioned above /but/ it quite possibly will fix your build problem.  Might be worth trying again with sandbox turned on, for lack of a better idea.
