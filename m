From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 23:55:12 +0000
Message-ID: <44842.rc212778686@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc212775614@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc212775614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212778686
X-GitHub-Login: ghost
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

Okay, I'll see if I can't get rid of the wrappers altogether, but I may still have to wrap the PYTHONPATH and maaaaaybe the PATH. If log_dir and data_dir aren't a problem, then I can easily get rid of the zeronet_service wrapper too.
