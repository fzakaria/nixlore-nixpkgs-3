From: "U007D" <U007D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Mon, 04 Sep 2017 15:03:41 +0000
Message-ID: <17126.c326983374@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-326983374
X-GitHub-Login: U007D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved.  For anyone else running into this problem:

@butterflya's description of possible solutions mentions a *2nd manual*, namely the `nixpkgs manual` (https://nixos.org/nixpkgs/manual/), which you may not have known about (I did not).

Unlike the `nixos manual` (https://nixos.org/nixos/manual/index.html), which does not mention `allowUnfree`, `nixpkgs manual` does explain how to get this working.  If you're like me, you've had a long search just to get here, so here is the relevant part:

>Nix comes with certain defaults about what packages can and cannot be installed, based on a package's metadata. By default, Nix will prevent installation if any of the following criteria are true:
>
>The package is thought to be broken, and has had its meta.broken set to true.
>
>The package's meta.license is set to a license which is considered to be unfree.
>
>The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered in to the package's meta.knownVulnerabilities.
>
>Note that all this is checked during evaluation already, and the check includes any package that is evaluated. In particular, all build-time dependencies are checked. nix-env -qa will (attempt to) hide any packages that would be refused.
>
>Each of these criteria can be altered in the nixpkgs configuration.
>
>The nixpkgs configuration for a NixOS system is set in the configuration.nix, as in the following example:
>```
>{
>  nixpkgs.config = {
>    allowUnfree = true;
>  };
>}
>```
>However, this does not allow unfree software for individual users. Their configurations are managed separately.
>
>A user's of nixpkgs configuration is stored in a user-specific configuration file located at ~/.config/nixpkgs/config.nix. For example:
>
>```
>{
>  allowUnfree = true;
>}
>```
(Note: you may have to create the `~/.config/nixpkgs` folder).

After making both of the above changes, listing available packages (`nix-env -qaP '*' --description`) will now include unfree packages.

I hope that is helpful for someone.
