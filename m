From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Wed, 01 Apr 2020 13:28:13 +0000
Message-ID: <79343.rc401614360@nixpkgs.nixlore.dev>
In-Reply-To: <79343.rc401613862@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.rc401613862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401614360
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/rgp $out/bin
> +    cp -r . $out/opt/rgp/
> +    # Breaks autoPatchelfHook and has no known usage
> +    rm $out/opt/rgp/AMDToolsDownloader
> +

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/auto-patchelf.sh#L107
