From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom_sta: fix build on 5.6
Date: Wed, 15 Apr 2020 20:14:39 +0000
Message-ID: <84736.rc409106907@nixpkgs.nixlore.dev>
In-Reply-To: <84736.rc409067010@nixpkgs.nixlore.dev>
References: <84736@nixpkgs.nixlore.dev> <84736.rc409067010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84736#discussion_r409106907
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation {
>      ./linux-4.12.patch
>      ./linux-4.15.patch
>      ./linux-5.1.patch
> +    # source: https://salsa.debian.org/Herrie82-guest/broadcom-sta/-/commit/247307926e5540ad574a17c062c8da76990d056f
> +    ./linux-5.6.patch

I had to change the patch to remove the amd64 prefix from the various paths.
