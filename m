From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Tue, 31 Mar 2020 15:32:55 +0000
Message-ID: <79343.rc401009600@nixpkgs.nixlore.dev>
In-Reply-To: <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401009600
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "RadeonDeveloperService"
> +    "RadeonDeveloperServiceCLI"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/rgp $out/bin
> +    cp -r . $out/opt/rgp/
> +    rm $out/opt/rgp/AMDToolsDownloader

Why? Please add a comment inline that explains why we remove `AMDToolsDownloader`.
