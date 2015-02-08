From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 17:02:25 +0000
Message-ID: <6227.c73419719@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73419719
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically we're trying to fix a hypothetical upstream project that uses
env in scripts that are generated on the fly?

I'm not convinced... I'd rather fix that problem if and when it appears.

I think it would be much nicer to remove /bin/sh as well...

On Sun, Feb 8, 2015, 5:10 PM Bjørn Forsman notifications@github.com wrote:

> @wmertens https://github.com/wmertens: I think that was just an
> example. If the code is written in nix to begin with, I agree, use
> ${stdenv.shell}. But what if the code came from an upstream project?
> 
> patchShebangs doesn't automatically solve all problems. It cannot handle
> scripts that are generated and run in the middle of a build.
> 
> If an /usr/bin/env script is placed in $out, fixupPhase will rewrite the
> shebang. So I don't think having /usr/bin/env shebangs in builders changes
> the hash-based dependency in any way.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73417371.
