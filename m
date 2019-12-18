From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 18 Dec 2019 15:44:38 +0000
Message-ID: <75449.c567087741@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-567087741
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Sorry this is somewhat of a manual/annoying process.

> This whole workflow feels like it's going to break every time e.g. haskell-lsp releases a newer version than ghcide can handle. Is that correct?

For the most part, yes.

> How would this situation ever stabilize?

There are some cases where the situation would stabilize:

-   On `release` branches of nixpkgs.

    `release` branches of `nixpkgs` don't get updates to the Haskell package versions.  So if you get `ghcide` working on one of the `release` branches, it will probably stay working forever.

-   If `ghcide` and `haskell-lsp` are released to stackage (and end up in an LTS release).

    nixpkgs tracks the latest LTS release, so packages from the LTS releases are almost always working, because they are all "known compatible".

    If the upstream authors of `ghcide` and `haskell-lsp` don't want to get compatible versions into stackage, maybe you could?

-   If you add specific versions of `haskell-lsp` and `ghcide` to `extra-packages` in `configuration-hackage2nix.nix` as suggested above.

    This will generate versions of `haskell-lsp` and `ghcide` like `haskell-lsp_0_18_0_0` and `ghcide_0_4_0_0` (or whatever) that you can use in overrides and are known to work together.

    These should continue working at least until other dependencies get too new.

-    If `ghcide` and `haskell-lsp` stop frequently releasing new versions to Hackage.

-------------------------------------------------------------------

Unfortunately, the Haskell stuff in nixpkgs doesn't work too well for new packages that aren't in Stackage and have frequent releases to Hackage.

As suggested by mpickering, creating an overlay with known package versions (or using a tool like `haskell.nix` to do this for you) might be the easiest solution.

Creating a `ghcide.nix` github repo that other people could also use might be helpful for the community as well.
