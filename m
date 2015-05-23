From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Sat, 23 May 2015 16:35:17 +0000
Message-ID: <7769.c104923007@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-104923007
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu Oh, I was going to point out my commit message documenting it, but it turns out it is totally wrong. The basic idea is do add the stuff from `.extras` to the derivation so the builder sees it. You can (actually) do that like this:

``` nix
myAgdaLibrary.overrideDerivation (self: { inherit (self.extras) AGDA_PACKAGE_PATH; })
```

I'd be open to adding a function to automate this (give it a list of Ids to inherit for example). Also, if there was some stock subset of `.extras` that was generally considered useful, I could make a passthru'd `.env` a la Haskell NG. I only just learned about `.env`, hence I didn't go that route before.
