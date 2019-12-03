From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.progressbar2: Fix
Date: Tue, 03 Dec 2019 16:11:12 +0000
Message-ID: <74867.rc353273315@nixpkgs.nixlore.dev>
In-Reply-To: <74867.rc352931179@nixpkgs.nixlore.dev>
References: <74867@nixpkgs.nixlore.dev> <74867.rc352931179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74867#discussion_r353273315
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      rm -r tests/__pycache__
> -    rm tests/*.pyc
> +    find tests -name "*.pyc" | xargs -r rm
>    '';

Just FYI:

It failed because `tests/*.pyc` does not expand to anything, hence `rm` ends up with an empty operand.

The proposed fix works because of the `-r` passed to `xargs`; It would have been more explicit if I used its expanded version `--no-run-if-empty`... (cf. https://linux.die.net/man/1/xargs)
