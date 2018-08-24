From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 23:28:06 +0000
Message-ID: <44842.rc212776244@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc212775614@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc212775614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212776244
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

Unfortunately, zeronet will not start without log_dir and data_dir set, so I think I understand why @fgaz made this a wrapper. Not sure about PYTHONPATH or PATH, though, but I remember having problems calling the .py directly without the wrapper.
