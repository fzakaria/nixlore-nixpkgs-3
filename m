From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide our manuals (nix, nixOS, nixOps) as pdf
Date: Thu, 05 Feb 2026 21:08:46 +0000
Message-ID: <21391.c3856222582@nixpkgs.nixlore.dev>
In-Reply-To: <21391@nixpkgs.nixlore.dev>
References: <21391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21391#issuecomment-3856222582
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both Nixpkgs and NixOS don't seem to provide function that builds the PDF versions, but it shouldn't be hard to add that.
> ### Nixpkgs
> 
> https://github.com/NixOS/nixpkgs/blob/master/doc/default.nix Checkout `nixpkgs`, then `$ nix-build -A doc`. There doesn't seem to be a function for building a PDF but that should be straightforward to add.
> ### NixOS
> 
> https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L97 Checkout `nixpkgs`, then `$ nix-build -A manual nixos/release.nix`

Thanks for this!

I guess the invocation for the nixpkgs manual must have changed. Looks like this for me:

```console
$ nix-build -A doc                         
error: attribute 'doc' in selection path 'doc' not found inside path '', whose contents are: { _type = "pkgs"; AAAAAASomeThingsFailToEvaluate = «thunk»; AMB-plugins = «thunk»; ArchiSteamFarm = «thunk»; AusweisApp2 = «thunk»; CHOWTapeModel = «thunk»; ChowCentaur = «thunk»; ChowKick = «thunk»; ChowPhaser = «thunk»; CoinMP = «thunk»; «25804 attributes elided» }
       Did you mean one of dfc, dog, doq, dtc or duc?
```

And unfortunately I was unable to build the HTML version of the nixos manual on my aarch64 machine (which I find a bit odd) but building the epub version with `nix-build -A manualEpub nixos/release.nix` works.
