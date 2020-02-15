From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Sat, 15 Feb 2020 18:21:24 +0000
Message-ID: <65245.rc379847282@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r379847282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -88,6 +90,16 @@ in
> [...]
>        };
> 
> +      initdbArgs = mkOption {
> +        type = with types; listOf str;
> +        default = [];
> +        example = [ "--data-checksums" "--allow-group-access" ];
> +        description = ''
> +          Additional arguments passed to <literal>initdb<literal> during data dir

For the record, this breaks the manual build: 6c6310787212acaba1b8f3a9b3bfd319015f00e2
