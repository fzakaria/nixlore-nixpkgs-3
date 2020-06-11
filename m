From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "src" does not accept option path variables as a parameter
Date: Thu, 11 Jun 2020 15:30:28 +0000
Message-ID: <56023.c642737827@nixpkgs.nixlore.dev>
In-Reply-To: <56023@nixpkgs.nixlore.dev>
References: <56023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56023#issuecomment-642737827
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed explanation.

> Now for the actual issue:
> 
>     * I'm attempting to rewrite the module to allow user-defined profiles to be loaded.
> 
>     * The way I want to do it is: the user lists the directory where they have custom profile files in `options.programs.firejail.customProfiles`. This is (hopefully) a directory full of firejail config files, named as `${command}.profile`. This is something probably every firejail user needs.
>     * I set up `options.programs.firejail.customProfiles` as `firejail-wrapped-binaries`' `src`, to import this user-defined, user-specific path into the store, to be able to build the package correctly.

This is exactly the point.  Every source file which makes it into the store in in nixpkgs needs to have an associated hash which can be checked at evaluation time.  This has to hold for everything that is imported into the store, otherwise it would not be possible to get a reproducible build.  Someone correct me if I'm wrong, but that should also apply to nixos (the derivation).
 
>     * Upon building, I get that the route specified in `options.programs.firejail.customProfiles` (in my case, /etc/nixos/firejail-profiles/) was not found. This is because the route wasn't copied into the store, probably because the path is an option.
I think that has to do with how sandboxing is done during building.

> 
>     * The same script works if I replace `src = cfg.customProfiles` with anything else, even `src = let path = "/etc/nixos/firejail-profiles"; in path`, so the issue is being caused by the Option, I think. It's what I am using right now, which does the trick, except I have to maintain the whole derivation myself right now.
I still do think that this is related to the datatype (path vs. string).

>
> Declaratively loading user-defined config files into the Nix store without having to make them write their own derivation (or setting up their own webserver) is, I believe, a realistic usecase, which is why I tried to open this issue as generically as possible. I guess The Nix Way of solving this issue would be by writing a DSL for Nix which can generate program-specific config files, but alas, I am far from being Nix virtuoso yet to fork the module that way (although I admit it would be pretty cool).

Well, that DSL can be as simple as having the user specify an attribute set like
```nix
{
  program1 = ''
config here
 '';
  program2 = ''
config also here
 '';
}
```
iterating over that with `mapAttrs` and writing out the files with `writeTextFile` or something.

Note, however, that this is a common problem when you want to influence per-user config from the nixpkgs derivation.  Usually, people use something like home-manager to generate declarative per-user configurations.  So I guess it also depends on whether these profiles are something which is considered part of the system, or part of a user's profile.
