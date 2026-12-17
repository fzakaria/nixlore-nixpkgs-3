From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Thu, 17 Dec 2026 13:57:14 +0000
Message-ID: <601630.rc4963255546@nixpkgs.nixlore.dev>
In-Reply-To: <601630.patch.79d8d4fed245@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev> <601630.patch.79d8d4fed245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#discussion_r4963255546
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217135714.YqzsKRVXY2i4KyP72ysIHfojFYIyMgisGIAuXeQzMMI@z>

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -85,11 +90,10 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    libusb1
>      nodejs_26
>      electron
> -    udev
> -  ];
> +  ]
> +  ++ moduleLibraries;

Correct me if I'm wrong, but I believe the libraries would only be needed at runtime, right? So we should be fine to remove this here, and only change the `LD_LIBRARY_PATH`
