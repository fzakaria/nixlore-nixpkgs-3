From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Fri, 13 Oct 2017 17:00:14 +0000
Message-ID: <24717.c336509696@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-336509696
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks.  I just gave it a try on my machine and it doesn't seem to work though.

```bash
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
...
$ nix-env -iA nixpkgs.withMan.nix
error: attribute ‘withMan’ in selection path ‘nixpkgs.withMan.nix’ not found
```

I'm guessing you maybe mean to add an appropriate `withMan` definition via `packageOverrides`?

I was also digging through things a bit to try and figure out why installing the `packageName.doc` didn't give me anything different than `packageName`.

If I'm understanding correctly it is because `nix-env` bases it off the `meta.outputsToInstall` attribute (presumably it just pulls those top-level attributes from the derivation) and the [`derivation`](https://github.com/NixOS/nix/blob/1dd29d7aebae706f3e90a18bbfae727f2ed03c70/corepkgs/derivation.nix) function doesn't override the `meta.outputsToInstall` attributes for each of the output specific derivation attributes it adds (i.e., the added `doc` attribute is identical to the `out` attribute except the `outputName` is different).

Perhaps the nixpkgs [mkDerivaiton](https://github.com/NixOS/nixpkgs/blob/8efe90a3f45d0b3be2fa266c51875c1fd1dc0998/pkgs/stdenv/generic/make-derivation.nix) function could fix this up after the fact?  Something like this maybe

```nix
outputsOld = ...;   # The current derivation
outputNames = ...;  # A list of the outputs

let
  outputsNew = listToAttrs outputsList;

  outputsList = map (name: {
      name = name;
      value = getAttr name outputsOld // outputsNew;
      all = map (x: x.value) outputsList;
      meta.outputsToInstall = [ name ];
    }) outputNames

  in
    getAttr outputsOld.name outputsNew // {
      meta.outputsToInstall = outputsOld.meta.outputsToInstall;
    }
```

(a bit ugly as we have to retie `derivation`'s recursive knot -- but not too horrible).
