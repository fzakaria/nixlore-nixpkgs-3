From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 18:02:32 +0000
Message-ID: <32866.rc158094445@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158094445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -61,7 +61,7 @@ in buildPythonApplication rec {
>        
>        Needs `services.gnome3.at-spi2-core.enable = true;` in `configuration.nix`.
>      '';
> -    maintainers = gnome3.maintainers ++ [ maintainters.berce ];
> +    maintainers = gnome3.maintainers ++ [ stdenv.lib.maintainters.berce ];

`lib` is already in scope, the issue is a typo maintain**T**ers
