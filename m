From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: 1.11.1 -> 1.12.0
Date: Mon, 04 May 2020 09:33:06 +0000
Message-ID: <86714.r404834256@nixpkgs.nixlore.dev>
In-Reply-To: <86714@nixpkgs.nixlore.dev>
References: <86714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86714#pullrequestreview-404834256
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Tests done:
* [x] download from Cachix:
  ```bash
  nix-store -r /nix/store/mfmnmsfs06crlg6wk2a1vwjp6dmjyd6d-osmium-tool-1.12.0 \
    --option binary-caches 'https://cache.nixos.org/ https://r-ryantm.cachix.org/' \
    --option trusted-public-keys '
    r-ryantm.cachix.org-1:gkUbLkouDAyvBdpBX0JOdIiD2/DP1ldF3Z3Y6Gqcc4c=
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    '
   ```
* [x] checked that the `osmium` binary is still the only file installed by the package
   ```bash
  nix run nixpkgs.tree -c tree /nix/store/mfmnmsfs06crlg6wk2a1vwjp6dmjyd6d-osmium-tool-1.12.0
  ```
  ```
  /nix/store/mfmnmsfs06crlg6wk2a1vwjp6dmjyd6d-osmium-tool-1.12.0
  └── bin
      └── osmium
  
  1 directory, 1 file
  ```
* [x] smoke-tested the included binary:
   * ```bash
     /nix/store/mfmnmsfs06crlg6wk2a1vwjp6dmjyd6d-osmium-tool-1.12.0/bin/osmium --version
     ```
     ```
     osmium version 1.12.0
     libosmium version 2.15.4
     Copyright (C) 2013-2020  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     ```
   * ```bash
     /nix/store/mfmnmsfs06crlg6wk2a1vwjp6dmjyd6d-osmium-tool-1.12.0/bin/osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible and identical to that produced with `n45lsdazsnd9642f2mxrxwvc9a173pc8-osmium-tool-1.11.1` currently included in NixOS 20.03)

Ship it! :shipit:

Reviewed-by: das-g <das-g@users.noreply.github.com>
