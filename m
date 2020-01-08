From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Wed, 08 Jan 2020 09:44:42 +0000
Message-ID: <77182.c571970365@nixpkgs.nixlore.dev>
In-Reply-To: <77182@nixpkgs.nixlore.dev>
References: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182#issuecomment-571970365
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aantron Again, this was just a soft suggestion. Your current workflow is fine, and further splitting the repo would probably hinder your processes, so I wouldn't want to push for that. Lots of package definitions, including `lwt`, are defined quite simply: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/lwt/4.x.nix, with a URL for the source that is built by interpolating a base string with the version number. Therefore, updates can be as simple as bumping the version number and fixing the sha to a new value (which is computed automatically and is there for reproducibility). Example for another OCaml package: https://github.com/NixOS/nixpkgs/commit/d3ff8e63591af3d883160a7e37e85bbc00fa5c6d. In some cases, it may additionally require other fixes, such as changing the list of dependencies. Example of the last `lwt` update: https://github.com/NixOS/nixpkgs/commit/6cffb5072f9ad20d3ddaa54469d9b38f8720291c.

Some parts of nixpkgs even use a bot that automates the version bump process when it is straightforward (see automated PR list: https://github.com/NixOS/nixpkgs/pulls/r-ryantm) and that is combined with automated tests, but it has never been used so far for OCaml packages (thus updates are always manually generated when a maintainer notices a package is outdated and it would be useful to bump the version number).

In the case of `lwt_ppx`, this just means that bumping the version number will always require more manual work, and more manual review, but this is perfectly fine.
