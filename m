From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.8 -> 3.0
Date: Wed, 12 Sep 2018 00:27:27 +0000
Message-ID: <46444.c420470597@nixpkgs.nixlore.dev>
In-Reply-To: <46444@nixpkgs.nixlore.dev>
References: <46444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46444#issuecomment-420470597
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at (an elided version of) ofborg's diff:

```
x86_64-linux    cabal2nix
x86_64-linux    crip
x86_64-linux    cvs
x86_64-linux    cvs2svn
x86_64-linux    cvs_fast_export
x86_64-linux    cvsps
x86_64-linux    nano
x86_64-linux    nix-prefetch-cvs
x86_64-linux    nix-prefetch-scripts
x86_64-linux    nix-update-source
x86_64-linux    reposurgeon
x86_64-linux    rssh
```

 * Haven't checked why `cabal2nix` has a nano dep.
 * `crip` replaces `$editor = vim` with a full path to nano (???)

CVS has `nano` as its buildInputs, explaining all of those other deps.

This looks like it won't be an issue *backporting*. Additionally, security and minor releases probably won't happen for versions earlier.
