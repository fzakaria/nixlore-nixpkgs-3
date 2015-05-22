From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod: "Unrecognized option --help, try --help"
Date: Fri, 22 May 2015 17:53:03 +0000
Message-ID: <7926.c104728520@nixpkgs.nixlore.dev>
In-Reply-To: <7926@nixpkgs.nixlore.dev>
References: <7926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7926#issuecomment-104728520
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are definitely not on (a recent version of) nixos-unstable. The attribute you installed, `ghcMod`, doesn't even exist anymore:

``` sh
$ nix-env -iA haskellPackages.ghcMod 
error: attribute ‘ghcMod’ in selection path ‘haskellPackages.ghcMod’ not found
```

Anyway, I guess the point is that `ghc-mod` is currently broken because of https://github.com/kazu-yamamoto/ghc-mod/issues/467, and the maintainers seems to be in no hurry releasing a fixed version. As of now, there is no way to use `ghc-mod` in Nix. People have apparently had success installing a current snapshot directly from the git repository, but there's no official release available that even compiles.
