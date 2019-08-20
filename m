From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.6.7 -> 1.6.8
Date: Tue, 20 Aug 2019 18:08:44 +0000
Message-ID: <67035.r277346775@nixpkgs.nixlore.dev>
In-Reply-To: <67035@nixpkgs.nixlore.dev>
References: <67035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67035#pullrequestreview-277346775
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:shipit: Ship it!

Tests done:
* built application osmium-tool, which depends on this library:
  ```bash
  nix-build -A osmium-tool https://github.com/r-ryantm/nixpkgs/archive/f4df1281c2e17ceecdb1ef39768c11676cd9b59f.tar.gz
  ```
* smoke-tested the resulting binary:
   * ```bash
     /nix/store/5866xrhsa7j29gir5fp90favazzry2k5-osmium-tool-1.10.0/bin/osmium --version
     ```
     ```
     osmium version 1.10.0
     libosmium version 2.15.1
     Copyright (C) 2013-2018  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     ```
   * ```bash
     /nix/store/5866xrhsa7j29gir5fp90favazzry2k5-osmium-tool-1.10.0/bin/osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible and identical to `nix run nixpkgs.osmium-tool -c osmium fileinfo $SOME_PBF_FILE` on NixOS 19.03)

Reviewed-by: das-g <das-g@users.noreply.github.com>
