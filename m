From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Tue, 26 Dec 2017 09:30:25 +0000
Message-ID: <32422.rc158686091@nixpkgs.nixlore.dev>
In-Reply-To: <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev> <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#discussion_r158686091
X-GitHub-Login: nbp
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

nit: I understand that this is supposed to be a memory optimization, but in this particular case, this modification would have no effect because the `_module.args` is an attribute set which is merged with the `//` update operator.

Also, pinning a specific version of Nixpkgs is frequent in companies, and the intent of this line would prevent the pinning from having any effect.  I guess, what you might do is add the `nixpkgs.externalPkgs` option to `nixos/modules/misc/nixpkgs.nix` and check that the user wants to use an external Nixpkgs if an another option is true.

What this module should do instead is set `nixpkgs.externalPkgs` to `self`, and let the configuration opt-in this optimization.  Note, the reason of adding an `externalPkgs` option should also benefit NixOps, which suffer from exactly the same issue.

So, I suggest to first remove this line, and do the `externalPkgs` option and setting it here in a follow-up issue.
