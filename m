From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc: Source links are broken, pointing at "release-19.09"
Date: Wed, 05 Jun 2024 08:27:51 +0000
Message-ID: <66917.c2149197280@nixpkgs.nixlore.dev>
In-Reply-To: <66917@nixpkgs.nixlore.dev>
References: <66917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66917#issuecomment-2149197280
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual rendering has since been reimplemented. The new n-r-d toolchain supports linking to `master` but expects `local` as a revision to do that:

https://github.com/NixOS/nixpkgs/blob/40066ba0d8bb20a611c618fffa7ee0706c5de6d5/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py#L59-L62

but that does not appear to be set anywhere.

Nixpkgs manual uses `master` instead:

https://github.com/NixOS/nixpkgs/blob/87bc60cf2e7104c368d8a3c5a9302ad1b8d3d864/doc/default.nix#L137

And NixOS manual receives it from argument to `default.nix`:

https://github.com/NixOS/nixpkgs/blob/87bc60cf2e7104c368d8a3c5a9302ad1b8d3d864/nixos/doc/manual/default.nix#L125

Which is set in the documentation module to a hardcoded version:

https://github.com/NixOS/nixpkgs/blob/6ee6ce815a89ac0d1e105884f5a7223005e92b5e/nixos/modules/misc/documentation.nix#L57
