From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Tue, 14 Aug 2018 07:41:12 +0000
Message-ID: <44842.rc209854979@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209852934@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209852934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r209854979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -12,24 +13,24 @@ python2Packages.buildPythonApplication rec {
> [...]
> +  # Wrap the main executable and set the log and data dir to something out of the store
>    postFixup = ''
>      makeWrapper "$out/share/zeronet.py" "$out/bin/zeronet" \
> -        --set PYTHONPATH "$PYTHONPATH" \
> -        --set PATH ${python2Packages.python}/bin \
> -        --add-flags "--log_dir \$HOME/.local/share/zeronet/logs" \
> -        --add-flags "--data_dir \$HOME/.local/share/zeronet"
> +      --set PYTHONPATH "$PYTHONPATH" \

Just double indent -> single indent.
