From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 18 Nov 2018 07:03:39 +0000
Message-ID: <49206.c439672415@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-439672415
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `STACK_IN_NIX_EXTRA_ARGS` environment variable looks like it has 178 separate arguments, but only 4 of those are duplicates.

I'm thinking that this is not a problem in the `generic-stack-builder`, but instead in `Cabal`.  I think `Cabal` is passing too many arguments to `hsc2hs`, which then passes too many arguments to `cc`.
