From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 20:10:32 +0000
Message-ID: <13622.c191941759@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191941759
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually :-1: because I don't think it is actually the "nix way", or at least not what most of nixpkgs does.

In practice, we actively try to discourage keeping multiple (i.e., precise) versions of things around because it creates a combinatorial explosion of configurations to test. Thus in practice, we try to trim down proliferating versions of things (see various attempts at cutting down the number of parallel versions of clang/LLVM, ruby, and so on) unless they're explicitly needed by particular packages that we also want.

So I don't think I've really seen the situation you describe, where people try to name their package files after very specific versions. In practice, most of the commits you see made to nixpkgs are someone making a very small bump to a version and its sha256, without changing the rest of the expression. I don't see people renaming files, creating new files for new versions, or that. And when they do, people try to discourage it. People create top-level aliases for e.g.,  `llvm` that expand to `llvm_37` because if possible we try to keep people not fixed to a particular version. The fewer packages are locked onto a version the easier the mass of packages is to test. Note that what I'm saying is different from version lockdown within a particular git commit, which obviously arises naturally from how Nix works. Instead, I'm saying that by and large, nixpkgs does not lock versions across nixpkgs commits, which is quite different. I see .nix filenames in nixpkgs as treading on the latter situation and thus deviating from nixpkgs common practice, and very precise derivation names (i.e., you end up with `/nix/store/somelonghash-llvm-3.7.1/`) as being in line with it.

Does that make sense? I feel like I'm doing a poor job at communicating a fairly subtle distinction. Perhaps more experienced Nix folks like @domenkozar or @vcunat can chime in to clarify (or correct me if I'm wrong).
