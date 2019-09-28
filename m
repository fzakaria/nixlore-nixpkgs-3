From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: 1.10.0 -> 1.11.0
Date: Sat, 28 Sep 2019 09:27:03 +0000
Message-ID: <69714.r294629647@nixpkgs.nixlore.dev>
In-Reply-To: <69714@nixpkgs.nixlore.dev>
References: <69714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69714#pullrequestreview-294629647
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Tests done:
* [x] download from Cachix:
  ```bash
  sudo nix-store -r /nix/store/w3nwd9048ah2ndhsfp175bwhm2xpi1yf-osmium-tool-1.11.0 \
    --option binary-caches 'https://cache.nixos.org/ https://r-ryantm.cachix.org/' \
    --option trusted-public-keys '
    r-ryantm.cachix.org-1:gkUbLkouDAyvBdpBX0JOdIiD2/DP1ldF3Z3Y6Gqcc4c=
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    '
   ```
* [x] checked that the `osmium` binary is still the only file installed by the package
   ```bash
  nix run nixpkgs.tree -c tree /nix/store/w3nwd9048ah2ndhsfp175bwhm2xpi1yf-osmium-tool-1.11.0
  ```
  ```
  /nix/store/w3nwd9048ah2ndhsfp175bwhm2xpi1yf-osmium-tool-1.11.0
  └── bin
      └── osmium
  
  1 directory, 1 file
  ```
* [x] smoke-tested the included binary:
   * ```bash
     /nix/store/w3nwd9048ah2ndhsfp175bwhm2xpi1yf-osmium-tool-1.11.0/bin/osmium --version
     ```
     ```
     osmium version 1.11.0
     libosmium version 2.15.2
     Copyright (C) 2013-2019  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     ```
   * ```bash
     /nix/store/w3nwd9048ah2ndhsfp175bwhm2xpi1yf-osmium-tool-1.11.0/bin/osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible and identical to that produced with `0f9wwq6rmpq1dkbgkhnmyjrm4m87f58j-osmium-tool-1.10.0` currently included in NixOS 19.03)

Ship it! :shipit:

Reviewed-by: das-g <das-g@users.noreply.github.com>
