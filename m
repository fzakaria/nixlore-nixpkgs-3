From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio service: add additional config options
Date: Sun, 09 Jul 2017 12:07:24 +0000
Message-ID: <27229.rc126302908@nixpkgs.nixlore.dev>
In-Reply-To: <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
References: <27229@nixpkgs.nixlore.dev> <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27229#discussion_r126302908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -29,6 +29,38 @@ in
> [...]
> +    };
> +
> +    secretKey = mkOption {
> +      default = "";
> +      type = types.str;
> +      description = ''
> +        Access key of 5 to 20 characters in length that clients use to access the server.
> +        If not set the generated key from <literal>configDir</literal> is used.

ok. so this means, when somebody prefer not store secrets in the nix store, the can fall back to this method? (using a generated one)
