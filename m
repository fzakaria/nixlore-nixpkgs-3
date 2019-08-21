From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmium: 2.15.1 -> 2.15.2
Date: Wed, 21 Aug 2019 13:06:37 +0000
Message-ID: <67190.c523448334@nixpkgs.nixlore.dev>
In-Reply-To: <67190@nixpkgs.nixlore.dev>
References: <67190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67190#issuecomment-523448334
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional tests done (in the interactive shell started by `nix-shell -p nix-review --run "nix-review wip"`:

* ```bash
  osmium --version
  ```
  ```
  osmium version 1.10.0
  libosmium version 2.15.2
  Copyright (C) 2013-2018  Jochen Topf <jochen@topf.org>
  License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
  This is free software: you are free to change and redistribute it.
  There is NO WARRANTY, to the extent permitted by law.
  ```
* ```bash
  osmium fileinfo $SOME_PBF_FILE
  ```
  (output looked sensible and identical to that of `nix run nixpkgs.osmium-tool -c osmium fileinfo $SOME_PBF_FILE` outside that nix-review shell on NixOS 19.03)
