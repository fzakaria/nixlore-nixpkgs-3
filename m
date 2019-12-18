From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 18 Dec 2019 13:46:54 +0000
Message-ID: <75449.c567037955@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-567037955
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion What you can do is send a PR adding a line to this list:

https://github.com/NixOS/nixpkgs/blob/c8c7398d849f5ea844977faf100a69817047daa6/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2475-L2536

like

```yaml
- haskell-lsp == 0.18.0.0 # for ghcide-0.4 (or whatever is the correct ghcide version)
```

Once this gets merge into `haskell-updates` and the update script run, it will create a `haskell-lsp_0_18_0_0` derivation.  This will exist as long as the `haskell-lsp == 0.18.0.0` line exists.

You should be able to use this package in an override to `ghcide`.  That will hopefully get ghcide building.
