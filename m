From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 23:21:33 +0000
Message-ID: <44842.rc212775614@nixpkgs.nixlore.dev>
In-Reply-To: <44842.patch.41f46f7e7ce5@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.patch.41f46f7e7ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212775614
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -12,24 +13,24 @@ python2Packages.buildPythonApplication rec {
> [...]
> -        --set PYTHONPATH "$PYTHONPATH" \
> -        --set PATH ${python2Packages.python}/bin \
> -        --add-flags "--log_dir \$HOME/.local/share/zeronet/logs" \
> -        --add-flags "--data_dir \$HOME/.local/share/zeronet"
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --set PATH ${python2Packages.python}/bin \
> +      --add-flags "--log_dir \$HOME/.local/share/zeronet/logs" \
> +      --add-flags "--data_dir \$HOME/.local/share/zeronet"

I don't think this binary should have been wrapped like this in the first place. Nix packages shouldn't pass convenience arguments, that's up to the user. If anything I'd argue to remove these arguments for the main binary and not have the `zeronet_service` wrapper, makes much more sense.
