From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: move from python-module to application
Date: Fri, 28 Feb 2020 08:53:22 +0000
Message-ID: <81192.rc385573896@nixpkgs.nixlore.dev>
In-Reply-To: <81192.patch.68b77792b072@nixpkgs.nixlore.dev>
References: <81192@nixpkgs.nixlore.dev> <81192.patch.68b77792b072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81192#discussion_r385573896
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

@jonringer just to clarify: Will you take care of the updates then? If so you can probably remove @k0ral and me. (If not I could of course keep maintaining it)
