From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack setup` fails to compile a sanity check
Date: Fri, 13 Jan 2017 13:23:18 +0000
Message-ID: <21744.c272441763@nixpkgs.nixlore.dev>
In-Reply-To: <21744@nixpkgs.nixlore.dev>
References: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744#issuecomment-272441763
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's at least a dozen different way to accomplish what you want. I'll just mention the simplest solutions to get you started. First, determine the paths to `libgmp`:

    $ gmplib=$(nix-build --no-out-link "<nixpkgs>" -A gmp.out)/lib
    $ gmpinc=$(nix-build --no-out-link "<nixpkgs>" -A gmp.dev)/include

Now, run `stack` with the arguments `--extra-include-dirs=$gmpinc --extra-lib-dirs=$gmplib`. Or configure those paths in `~/.stack/config.yaml` globally so that don't have to bother typing them on the command line. Alternatively, install `libgmp` into a `nix-env` user profile, like

    $ nix-env -p /nix/var/nix/profiles/$USER/libgmp -f "<nixpkgs>" -iA gmp

..., and use the paths `/nix/var/nix/profiles/$USER/libgmp/{include,lib}` instead, which have advantage that they remain valid after after you've update to a new library version, i.e. by running:

    $ nix-env -p /nix/var/nix/profiles/$USER/libgmp -f "<nixpkgs>" -u

Last but not least, it's probably a bad idea to use `stack setup` at all when you have Nix available and chances are that you'll be much better off with stack's Nix support, i.e. by specifying the `--nix` flag.
