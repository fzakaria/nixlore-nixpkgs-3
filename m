From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 00:40:14 +0000
Message-ID: <73443.c554807214@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554807214
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@complyue

You're conclusions sound correct.

The following:

> ```console
> $ nix-shell '<nixpkgs>' -A 'haskellPackages.websockets'
> ```
doesn't work because `nix-shell` only provides the direct dependencies to the environment it creates for you.  It appears that `websockets` doesn't directly depend on `zlib`. One of the dependencies of `websockets` (I think `streaming-commons`?) depends on `zlib`.

However, either of the following should work:

> ```console
> nix-shell -E 'with import <nixpkgs> {}; haskellPackages.shellFor {packages=p: [p.websockets];}'
> ```
Or, the equivalent:
```console
$ nix-shell -A haskellPackages.websockets.env '<nixpkgs>'
```
If you look at the source code, you can see that `haskellPackages.websockets.env` is using `shellFor` under the hood:

https://github.com/NixOS/nixpkgs/blob/4388c3190ebd0086da7b0b308aa3f689658339bd/pkgs/development/haskell-modules/generic-builder.nix#L480-L483

`shellFor` knows to pull out _all_ system dependencies for _all_ transitive dependencies and make them available in the environment.

Here are the lines that do this:

https://github.com/NixOS/nixpkgs/blob/4388c3190ebd0086da7b0b308aa3f689658339bd/pkgs/development/haskell-modules/make-package-set.nix#L284

https://github.com/NixOS/nixpkgs/blob/4388c3190ebd0086da7b0b308aa3f689658339bd/pkgs/development/haskell-modules/make-package-set.nix#L296

https://github.com/NixOS/nixpkgs/blob/4388c3190ebd0086da7b0b308aa3f689658339bd/pkgs/development/haskell-modules/make-package-set.nix#L310

---------------------------------------------------------------------------------------------------------

> my local project fails build when my overlay for custom GHC is effective, while it builds okay without that overlay

Could you add some more information about this?  I'm having trouble understanding what is going on, or how to reproduce this issue you're seeing.
