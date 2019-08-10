From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Sat, 10 Aug 2019 14:40:25 +0000
Message-ID: <65706.rc312705047@nixpkgs.nixlore.dev>
In-Reply-To: <65706.patch.400c6aac71fb@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.patch.400c6aac71fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r312705047
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -48,19 +41,140 @@ let
> [...]
> +          description = ''
> +            Path to the unix socket file on which to accept FastCGI requests.
> +            <note><para>This option is read-only and managed by NixOS.</note></para>
> +          '';
> +        };
> +
> +        listen = mkOption {
> +          type = types.str;

`types.path` can be used
