From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: propagate system to nested configurations
Date: Sat, 29 Feb 2020 05:51:33 +0000
Message-ID: <81241.c592893835@nixpkgs.nixlore.dev>
In-Reply-To: <81241@nixpkgs.nixlore.dev>
References: <81241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81241#issuecomment-592893835
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS evaluation starts by calling `nixos/lib/eval-config.nix`. This takes a `system` parameter that defaults to `builtins.currentSystem`. The implementation of `nesting.clone` and `nesting.children` is based on calling this entry point again to evaluate an entirely separate NixOS, and then linking the result into the parent.

The problem was that the nested calls to the entry point did not set the `system` argument when calling `eval-config.nix`, which caused it to default to `builtins.currentSystem`. All nested configurations were built for the same system as the evaluating system. To fix this, it was sufficient to set the `system` to the same value as the top-level `eval-config.nix`, which is stored in `config.nixpkgs.system`.

There's an added complication in that the system values are encoded in the `pkgs` argument, which is derived from `config.nixpkgs.system`, `config.nixpkgs.localSystem`, `config.nixpkgs.crossSystem`, and `config.nixpkgs.pkgs` (for details, see [`nixos/modules/nixpkgs.nix`][]). Since there's no actual place where the value of `system` argument to `eval-config.nix` value is preserved, it's possible that some configurations will be surprising. In particular, `config.nixpkgs.system` will be inherited by all nested configurations, but the other parameters will not. This distinction likely only applies to `nesting.children`, which try not to inherit the parent configuration.

To prevent `config.nixpkgs.system` from being inherited unexpectedly, we could add a new internal option that stores the initial `system` passed to `eval-config.nix`, and use that for the nested calls.

[`nixos/modules/nixpkgs.nix`]: https://github.com/NixOS/nixpkgs/blob/806fac5d109cdc6653c33a18924dac31ac477a2b/nixos/modules/misc/nixpkgs.nix
