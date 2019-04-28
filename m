From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Sun, 28 Apr 2019 19:48:58 +0000
Message-ID: <60386.rc279209507@nixpkgs.nixlore.dev>
In-Reply-To: <60386.patch.463faedb4d6b@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev> <60386.patch.463faedb4d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#discussion_r279209507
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

Things with `buildGoModule` only have one output `out`.

So you just need to find an appropriate place for this within FHS, or maybe add another output for it.
