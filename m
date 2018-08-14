From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Tue, 14 Aug 2018 07:37:25 +0000
Message-ID: <44842.rc209854157@nixpkgs.nixlore.dev>
In-Reply-To: <44842.patch.41f46f7e7ce5@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.patch.41f46f7e7ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r209854157
X-GitHub-Login: fgaz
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

I think you can just use the first wrapper. If you pass a second set of `--log_dir` and `--data_dir`, it will override the first.
