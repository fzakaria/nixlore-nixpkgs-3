From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: move from python-module to application
Date: Sat, 29 Feb 2020 09:09:10 +0000
Message-ID: <81192.rc386014332@nixpkgs.nixlore.dev>
In-Reply-To: <81192.rc385573896@nixpkgs.nixlore.dev>
References: <81192@nixpkgs.nixlore.dev> <81192.rc385573896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81192#discussion_r386014332
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
> @@ -44,24 +43,28 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
> -    homepage = https://nicolargo.github.io/glances/;
> +    homepage = "https://nicolargo.github.io/glances/";
>      description = "Cross-platform curses-based monitoring tool";
>      license = licenses.lgpl3;
> -    maintainers = with maintainers; [ primeos koral ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ jonringer primeos koral ];

> I usually check repology every month to see if i need to update anything. I don't think it hurts having many maintainers

ok, in that case I'll keep following the upstream release feed for new updates
