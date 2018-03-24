From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Sat, 24 Mar 2018 13:41:38 +0000
Message-ID: <32422.rc176909531@nixpkgs.nixlore.dev>
In-Reply-To: <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev> <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#discussion_r176909531
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20251,6 +20251,42 @@ with pkgs;
> [...]
> +   * custom system attribute.
> +   */
> +  nixos = configuration:
> +    (import (pkgs.path + "/nixos/lib/eval-config.nix") {
> +      inherit (pkgs) system;
> +      modules = [(
> +                  {lib,...}: {
> +                    config.nixpkgs.pkgs = lib.mkDefault self;

nit: `config.nixpkgs.pkgs = lib.mkDefault pkgs;`  Otherwise this would only capture packages from all-packages and none of the one added by any of the overlays. This is a defect of the `all-packages.nix` file.
