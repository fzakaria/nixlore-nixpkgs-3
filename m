From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: init at 0.5.0
Date: Sun, 21 Jan 2018 07:02:52 +0000
Message-ID: <34096.rc162802367@nixpkgs.nixlore.dev>
In-Reply-To: <34096.rc162802331@nixpkgs.nixlore.dev>
References: <34096@nixpkgs.nixlore.dev> <34096.rc162802331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34096#discussion_r162802367
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # flameshot.pro assumes qmake is being run in a git checkout and uses it
> +    # to determine the version being built. Let's replace that.
> +    "VERSION=${version}"
> +    "PREFIX=/"
> +  ];
> +  patchPhase = ''
> +    sed -i 's/VERSION =/#VERSION =/g' flameshot.pro
> +    sed -i 's,USRPATH = /usr/local,USRPATH = /,g' flameshot.pro

For convenience, here's flameshot.pro: https://github.com/lupoDharkael/flameshot/blob/v0.5.0/flameshot.pro
