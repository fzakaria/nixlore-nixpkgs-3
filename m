From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 19:32:24 +0000
Message-ID: <70609.rc332197349@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332134952@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332197349
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      pkg-config
> +    ];
> +
> +  # CMake needs a little help to find BoxFort and pkg-config
> +  preConfigure = ''
> +    mkdir -p .third-party
> +    cp -r ${boxfort} .third-party/boxfort
> +    cp -r ${pkg-config} .third-party/pkg-config

I saw that being used in another pull request discussion, will test with `ln`
