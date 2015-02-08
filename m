From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 15:52:04 +0000
Message-ID: <6227.c73416593@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73416593
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so in these particular cases, ${stdenv.shell} should have been used
instead of `/usr/bin/env bash` in the creation of the script and it would
have referred to the correct bash from the start. There's also writeScript
which helps making the script (
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L14-L38
)

In fact you don't even need to give the shebang for bash scripts, if
there's no shebang and it's executable, bash will run it as a bash script.
There are many writeScript invocations in nixpkgs that depend on this.

The only thing I can think of where it would be nice to have env is when
running scripts from your homedir while debugging a build, and even you
could manually do "perl myscript" or whatever. I'm not convinced, I'm in
fact happy that the lack of env forces better dependency writing.

After all, when the build completes and there are still calls to env
somehow, they will not be counted in the hash-based dependency discovery.

So I'm still not convinced.

On Sun Feb 08 2015 at 2:49:31 PM Peter Simons notifications@github.com
wrote:

> utdemir/handsy#5 https://github.com/utdemir/handsy/issues/5 is a
> concrete example that illustrates this kind of failure. The code assumes
> that /usr/bin/env exists and tries to use if for portable program
> execution. patchShebang cannot fix it, though, because those assumptions
> are hidden somewhere in the Haskell code.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73411502.
