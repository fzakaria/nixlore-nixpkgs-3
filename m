From: "plutotulp" <plutotulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package hnetcdf problem to install
Date: Fri, 05 Oct 2018 23:30:28 +0000
Message-ID: <47876.c427524881@nixpkgs.nixlore.dev>
In-Reply-To: <47876@nixpkgs.nixlore.dev>
References: <47876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47876#issuecomment-427524881
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not involved with the NixOS Hackage packages. I'm just a normal user who saw your issue and figured I could try to help out a bit. 

It looks like hnetcdf has outdated dependencies. The things it depends on have moved on, and those newer versions are what is included in NixOS now. 

NixOS does not package all versions of all packages on Hackage and then try to solve build constraints at run-time. It packages a snapshot of package versions that hopefully work well together. That requires Hackage package maintainers to keep updating their packages to work with new versions of their dependencies, and that has not happened in this case.

You can build from an older NixOS release instead, with a hackage snapshot from before the dependencies ran away:

> nix-channel --add https://nixos.org/channels/nixos-16.09 nixos169
> nix-channel --update
> nix-env -iA nixos169.haskellPackages.hnetcdf

Note that the `nix-env` command is probably not what you really wanted, though. It does build the package, but when you run `ghc-pkg list` it does not show up on the list. The big problem is that the GHC installation is immutable, and adding packages to it means mutation. Instead, it is normal to use multiple ad-hoc environments of ghc with different sets of registered packages, using ghcWithPackages:

> nix-shell -I ~/.nix-defexpr/channels/nixos169 -p 'haskellPackages.ghcWithPackages (hpkgs: with hpkgs; [ hnetcdf ])'

Make sure to check out the nixpkgs manual's "User's Guide to the Haskell infrastructure", too! Hope this helps a little bit, and best of luck.
