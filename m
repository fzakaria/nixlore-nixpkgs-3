From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 15 Nov 2018 16:16:35 +0000
Message-ID: <47684.c439097274@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-439097274
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These kinds of attributes should not be included in `all-packages.nix`! They confuse tools like `nix-env` and Hydra (see e.g. https://github.com/NixOS/nixpkgs/pull/50405) and are IMHO confusing to users (e.g. why is something that is not a package in something called `pkgs`?).

> Would you really want to point people at these weird, undocumented deep imports?

It may be undocumented but so is an attribute in `all-packages.nix`. And importing a file is less weird than getting a function for testing from something called `pkgs`. (It's also no weirder than, say, `#include <stdlib.h>`.)

BTW, the flake mechanism should provide a better way to handle this by giving tools like `nix-env` a dedicated entry point into Nixpkgs.
