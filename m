From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:23:50 +0000
Message-ID: <17670.rc80864729@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80864729
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/ethereum/mist/releases/download/v${version}/${_name}.deb";
> +    sha256 = "0kyszkjqhas74gazr80y853z2nycn6fh2mysn5pplpqkhmpz3yl8";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/ethereum/mist/master/icons/wallet/icon.png";

This will break as soon someone updates the icon in master.
