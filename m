From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Wed, 10 Jun 2020 15:09:58 +0000
Message-ID: <86775.c642073433@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-642073433
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Second, when you refer to "it", do you mean the `shellFor` function, or the `callCabal2nix` function? The `shellFor` function is based on the packages that get passed in.

`shellFor`, sorry I wasn't very clear.

> @expipiplus1 First of all, does something like this work as a work around?
> 
> ```nix
> let myPkgNoSrc = lib.attrsets.filterAttrs (n: _: n != "src") myPackage;
> in shellFor { packages = p: [ myPkgNoSrc ]; }
> ```

@jmininger I think so, however I like to use just one default.nix file for shells and building, so I'd have to toggle that behavior with `isInNixShell` (or whatever that is). It also gets complicated when one already has a source filter (I don't think they compose, but I could be wrong on this).

The crux of this issue is that it's wrong for `shellFor` to depend on anything but the `package.yaml`s (or `package-name.cabal`) as these are the only files which could possibly influence the output. This misstating of dependencies can sometimes carry a substantial performance penalty moving gigabytes into the store. 

I think the correct solution would be to restate `combinedPackages` to avoid using `outPath` (which is what pulls in the dependency on `src`).
