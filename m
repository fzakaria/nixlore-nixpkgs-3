From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not run under nixos
Date: Sat, 23 Nov 2019 18:03:06 +0000
Message-ID: <73051.c557819656@nixpkgs.nixlore.dev>
In-Reply-To: <73051@nixpkgs.nixlore.dev>
References: <73051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73051#issuecomment-557819656
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing because of a problem with the Theano package.  I'm looking into a solution.

Essentially, on first import, attempts to compile some code and throw it into your home directory under ~/.theano

Nix is catching this because the temp directory it is using is outside of the pure area, `/run/user/1000` in this case.  You can work around it by setting the `$TMPDIR` variable to the current directory, and importing once, it will then put the compiled files into your home directory, and it will work, even across uninstalling and reinstalling the program.

But of course, this isn't a very good solution and certainly isn't the NixOS Way(TM).  It would be better if it built these files on install and kept them in the store.  I'm looking into doing just that.
