From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 16:10:11 +0000
Message-ID: <6227.c73417371@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73417371
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: I think that was just an example. If the code is written in nix to begin with, I agree, use ${stdenv.shell}. But what if the code came from an upstream project?

patchShebangs doesn't automatically solve all problems. It cannot handle scripts that are generated and run in the middle of a build.

If an /usr/bin/env script is placed in $out, fixupPhase will rewrite the shebang. So I don't think having /usr/bin/env shebangs in builders changes the hash-based dependency in any way.
