From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add new fonts
Date: Wed, 25 Apr 2018 12:04:19 +0000
Message-ID: <39477.rc184033368@nixpkgs.nixlore.dev>
In-Reply-To: <39477.patch.0c02d1539465@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev> <39477.patch.0c02d1539465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477#discussion_r184033368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sarasa-gothic/default.nix b/pkgs/data/fonts/sarasa-gothic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    cp *.ttf $out/share/fonts/truetype
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];

Setting phases directly is very discouraged, should work without it.
