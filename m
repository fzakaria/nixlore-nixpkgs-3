From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: init at 0.5.0
Date: Sun, 21 Jan 2018 07:00:16 +0000
Message-ID: <34096.rc162802312@nixpkgs.nixlore.dev>
In-Reply-To: <34096.patch.f08394436a4a@nixpkgs.nixlore.dev>
References: <34096@nixpkgs.nixlore.dev> <34096.patch.f08394436a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34096#discussion_r162802312
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "PREFIX=/"
> +  ];
> +  patchPhase = ''
> +    sed -i 's/VERSION =/#VERSION =/g' flameshot.pro
> +    sed -i 's,USRPATH = /usr/local,USRPATH = /,g' flameshot.pro
> +  '';
> +
> +  installFlags = [ "INSTALL_ROOT=$(out)" ];

Cargo culted. Not sure if this is idiomatic.
