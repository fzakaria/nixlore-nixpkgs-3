From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.6.4 -> 1.6.7
Date: Tue, 12 Mar 2019 23:51:34 +0000
Message-ID: <57376.c472225126@nixpkgs.nixlore.dev>
In-Reply-To: <57376@nixpkgs.nixlore.dev>
References: <57376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57376#issuecomment-472225126
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests done:
* built application osmium-tool, which depends on this library:
  ```bash
  nix-build -A osmium-tool https://github.com/r-ryantm/nixpkgs/archive/732228d3d10953aa44bb92559e6e2eb0d8947294.tar.gz
   ```
* smoke-tested the resulting binary:
   * ```bash
     /nix/store/xaf5pacf80ri2k37lsalhxn0a2wmmscf-osmium-tool-1.10.0/bin/osmium --version
     ```
     ```
     osmium version 1.10.0
     libosmium version 2.15.0
     Copyright (C) 2013-2018  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     
     ```
   * ```bash
     /nix/store/xaf5pacf80ri2k37lsalhxn0a2wmmscf-osmium-tool-1.10.0/bin/osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible)
