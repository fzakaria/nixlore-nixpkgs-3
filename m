From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 13:10:19 +0000
Message-ID: <70609.rc332008406@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332005758@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332005758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332008406
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      pkg-config
> +      python3
> +      git
> +    ];
> +
> +  preConfigure = ''
> +    mkdir -p /usr/bin
> +    ln -s ${coreutils}/bin/env /usr/bin/env

There's a shebanged script in the `boxfort` build process and I couldn't make it work in a non-NixOS environment for some reason.
