From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio service: add additional config options
Date: Sun, 09 Jul 2017 12:05:10 +0000
Message-ID: <27229.rc126302847@nixpkgs.nixlore.dev>
In-Reply-To: <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
References: <27229@nixpkgs.nixlore.dev> <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27229#discussion_r126302847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -29,6 +29,38 @@ in
> [...]
>      };
> 
> +    accessKey = mkOption {
> +      default = "";
> +      type = types.str;
> +      description = ''
> +        Specify the Secret key of 8 to 40 characters in length that clients use to access the server.
> +        If not set the generated key from <literal>configDir</literal> is used.

There should be an option to not store secrets in the nix store. For background: https://github.com/NixOS/nixpkgs/issues/24288
