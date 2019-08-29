From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Thu, 29 Aug 2019 12:53:22 +0000
Message-ID: <67684.rc319052665@nixpkgs.nixlore.dev>
In-Reply-To: <67684.rc319041235@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev> <67684.rc319041235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#discussion_r319052665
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

Yes, it is. Any other necessary things besides the changelog? I'm not really familiar with all the infrastructure, so will be grateful for any hints.
