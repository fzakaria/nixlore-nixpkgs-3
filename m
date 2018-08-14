From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Tue, 14 Aug 2018 07:41:55 +0000
Message-ID: <44842.rc209855131@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209854157@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209854157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r209855131
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -12,24 +13,24 @@ python2Packages.buildPythonApplication rec {
> [...]
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --set PATH ${python2Packages.python}/bin \
> +      --add-flags "--log_dir \$HOME/.local/share/zeronet/logs" \
> +      --add-flags "--data_dir \$HOME/.local/share/zeronet"
> +
> +    makeWrapper "$out/share/zeronet.py" "$out/bin/zeronet_service" \
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --set PATH ${python2Packages.python}/bin

That's already defined in the conf this service generates.
Better for ease-of-use and less possible problems.
