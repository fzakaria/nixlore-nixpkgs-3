From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Fri, 09 Apr 2021 23:48:10 +0000
Message-ID: <67684.rc610953848@nixpkgs.nixlore.dev>
In-Reply-To: <67684.rc319041235@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev> <67684.rc319041235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#discussion_r610953848
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -18,9 +18,9 @@ in
>      };
>  
>      dataDir = mkOption {
> -      default = "/var/lib/minio/data";
> -      type = types.path;
> -      description = "The data directory, for storing the objects.";
> +      default = [ "/var/lib/minio/data" ];
> +      type = types.listOf types.path;

It took me a while to find it :)
