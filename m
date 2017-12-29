From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Fri, 29 Dec 2017 00:19:13 +0000
Message-ID: <32422.rc159013870@nixpkgs.nixlore.dev>
In-Reply-To: <32422.rc158686091@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev> <32422.rc158686091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#discussion_r159013870
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19512,6 +19512,37 @@ with pkgs;
> [...]
> +   * If you want to call this function from a system that is not
> +   * supported by NixOS, you will need to initialise NixPkgs with a
> +   * custom system attribute.
> +   */
> +  nixosEvaluate = configuration:
> +    (import (pkgs.path + "/nixos/lib/eval-config.nix") {
> +      inherit (pkgs) system;
> +      modules = [{ config._module.args.pkgs = self; }]

Thanks for catching my mistake.

I think we disagree on the purpose of the function and both purposes are legitimate, so maybe we should have two functions? Like

### `pkgs.nixos`

 * build a NixOS from current `pkgs`
 * pinned by pinning `pkgs`
 * implemented in terms of `nixosNew` with `externalPkgs` and assertions that prevent `config.nixpkgs.*` settings because they conflict.
 * does not introduce `NIX_PATH` dependency

### `pkgs.nixosNew`

 * build a NixOS from a full-blown configuration that defines its own `config.nixpkgs.*`
 * NixOS-style pinning with `config.nixpkgs.*`
 * evaluates a new NixPkgs based on config unless `externalPkgs` is set. `externalPkgs` comes with documentation about ignoring other `config.nixpkgs.*` options.
 * does not introduce `NIX_PATH` dependency

I'll focus on `externalPkgs` before continuing on this PR though.
