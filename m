From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmium: 2.15.4 -> 2.15.5
Date: Sat, 02 May 2020 16:33:29 +0000
Message-ID: <86597.r404541758@nixpkgs.nixlore.dev>
In-Reply-To: <86597@nixpkgs.nixlore.dev>
References: <86597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86597#pullrequestreview-404541758
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Tests done:
* [x] `nixpkgs-review pr 86597`

Then, in the resulting shell:
* [x] checked what's being tested
  ```bash
  nix run nixpkgs.tree -c tree results/
  ```
  ```
  results/
  ├── libosmium -> /nix/store/vfqa1v7cciwvgkmwc051igiafw3dzwv7-libosmium-2.15.5
  ├── osmium-tool -> /nix/store/505qykak66bck5w6384p4x7l587rrhnb-osmium-tool-1.11.1
  ├── python27Packages.pyosmium -> /nix/store/lv8v6abw58zrpa2wgam06c6gp1jk4q63-python2.7-pyosmium-2.15.3
  ├── python37Packages.pyosmium -> /nix/store/clgai0a08191ib2rcvdilm0dkrf2lz01-python3.7-pyosmium-2.15.3
  └── python38Packages.pyosmium -> /nix/store/kxf6ascra2f1700l32sy6qrrnsnc189b-python3.8-pyosmium-2.15.3

  5 directories, 0 files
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
     libosmium version 2.15.5
     Copyright (C) 2013-2019  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     ```
   * ```bash
     osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible and identical to that produced with `n45lsdazsnd9642f2mxrxwvc9a173pc8-osmium-tool-1.11.1` currently included in NixOS 20.03)

(I didn't test pyosmium.)

Ship it! :shipit:

Reviewed-by: das-g <das-g@users.noreply.github.com>
