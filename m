From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 15:37:33 +0000
Message-ID: <33369.c355042433@nixpkgs.nixlore.dev>
In-Reply-To: <33369@nixpkgs.nixlore.dev>
References: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369#issuecomment-355042433
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's the `.man` output, blargh.

FWIW, `llvm_5.man` derivations for the two commits:

* `ade98...`: `/nix/store/2zn0qq47f3m1g87yalwc0vfqbq8cvnhg-llvm-5.0.0.drv`
* `1bc...`: `/nix/store/26sdadc99f55wgpcljh38q4ava803m8d-llvm-5.0.0.drv`

Honestly these LLVM/clang man pages might be more trouble than they're worth...

I suppose the question is now "why isn't this cached?".
  
EDIT: Answer appears to be "we only build and cache all of `llvmPackages`, so which is currently LLVM 4 (cc #33374)".
(we use `recurseIntoAttrs` for `llvmPackages` but not others; I'll submit a PR to have this changed...)
