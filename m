From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Mon, 29 Apr 2019 12:05:00 +0000
Message-ID: <60386.rc279334676@nixpkgs.nixlore.dev>
In-Reply-To: <60386.rc279209507@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev> <60386.rc279209507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#discussion_r279334676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
> @@ -1,21 +1,17 @@
> [...]
>    };
>  
> -  goDeps = ./deps.nix;
> -
> -  outputs = [ "bin" "out" ];
> +  modSha256 = "025p891klwpid5fw4z39fimgfkwgkcwqpn5276hflzdp1hfv35ly";
>  
>    postInstall = ''

I see you can specify it with the `-t` flag. Is it possible for it load it from a default location?

Also the issue here was just that `out` already exists since things using `buildGoModule` only have one output `out`. Whereas before with `buildGoPackage` it was `bin` and then `out`.

So maybe just add another output `index` for this file.
