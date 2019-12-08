From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmium: 2.15.3 -> 2.15.4
Date: Sun, 08 Dec 2019 21:21:29 +0000
Message-ID: <75271.r328633132@nixpkgs.nixlore.dev>
In-Reply-To: <75271@nixpkgs.nixlore.dev>
References: <75271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75271#pullrequestreview-328633132
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Tests done:
* [x] `nix-review pr 75271`

Then, in the resulting shell:
* [x] checked what's being tested
  ```bash
  nix run nixpkgs.tree -c tree results/
  ```
  ```
  results/
  ├── libosmium -> /nix/store/z6gf1indcbd2ad1w0xbli2la7pksm6jl-libosmium-2.15.4
  └── osmium-tool -> /nix/store/4rzwxk25hghd46d2l3gkn384bmaav4l9-osmium-tool-1.11.1

  2 directories, 0 files
  ```
  ```bash
  nix run nixpkgs.tree -c tree results/osmium-tool
  ```
  ```
  results/osmium-tool
  └── bin
      └── osmium

  1 directory, 1 file
  ```
* [x] smoke-tested the included binary:
   * ```bash
     osmium --version
     ```
     ```
     osmium version 1.11.1
     libosmium version 2.15.4
     Copyright (C) 2013-2019  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.     ```
   * ```bash
     osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible and identical to that produced with `680hmhvlzzyxkl7ch1i7f4c3y4lh81f7-osmium-tool-1.10.0` currently included in NixOS 19.03)

Ship it! :shipit:

Reviewed-by: das-g <das-g@users.noreply.github.com>
