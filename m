From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Wed, 01 Apr 2020 11:17:03 +0000
Message-ID: <79343.rc401539134@nixpkgs.nixlore.dev>
In-Reply-To: <79343.rc401008082@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.rc401008082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401539134
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/rgp $out/bin
> +    cp -r . $out/opt/rgp/
> +    rm $out/opt/rgp/AMDToolsDownloader
> +
> +    for prog in $progs; do

I thought it would be easier to read, that was the only reason.
