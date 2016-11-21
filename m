From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add tmpfs options
Date: Mon, 21 Nov 2016 19:18:44 +0000
Message-ID: <20557.rc88967237@nixpkgs.nixlore.dev>
In-Reply-To: <20557.rc88783025@nixpkgs.nixlore.dev>
References: <20557@nixpkgs.nixlore.dev> <20557.rc88783025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557#discussion_r88967237
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -510,6 +514,15 @@ in
> [...]
>              };
>  
> +            tmpfs = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "/var" ];
> +              description = ''
> +                Mount a tmpfs file system into the container.

I updated the documentation to reflect the list better.
