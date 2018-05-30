From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfitsio: add Darwin support
Date: Wed, 30 May 2018 21:18:25 +0000
Message-ID: <41254.rc191926235@nixpkgs.nixlore.dev>
In-Reply-To: <41254.patch.d629daeb2c9e@nixpkgs.nixlore.dev>
References: <41254@nixpkgs.nixlore.dev> <41254.patch.d629daeb2c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41254#discussion_r191926235
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -8,9 +8,11 @@
>      sha256 = "07fghxh5fl8nqk3q0dh8rvc83npnm0hisxzcj16a6r7gj5pmp40l";
>    };
>  
> +  patches = [ ./darwin-curl-config.patch ./darwin-universal.patch ];
> +
>    # Shared-only build
>    buildFlags = "shared";
> -  patchPhase = '' sed -e '/^install:/s/libcfitsio.a //' -e 's@/bin/@@g' -i Makefile.in

👍
