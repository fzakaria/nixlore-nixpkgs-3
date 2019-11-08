From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxfort: unstable-2019-09-19 -> unstable-2019-10-09
Date: Fri, 08 Nov 2019 13:02:15 +0000
Message-ID: <73037.rc344162894@nixpkgs.nixlore.dev>
In-Reply-To: <73037.rc344157627@nixpkgs.nixlore.dev>
References: <73037@nixpkgs.nixlore.dev> <73037.rc344157627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73037#discussion_r344162894
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,31 +1,35 @@
> [...]
> +    meson
> +    ninja
>    ];
>  
> -  checkInputs = with python37Packages; [ cram ];
> +  preConfigure = ''
> +    patchShebangs ci/isdir.py
> +  '';

I remember having had to deal with it on my personal PR, probably because I was already using `2019-10-09` before
