From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 00:15:40 +0000
Message-ID: <65706.rc309943049@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309931003@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309931003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309943049
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -48,6 +31,83 @@ let
> [...]
> +            <note><para>This option is read-only and managed by NixOS.</note></para>
> +          '';
> +        };
> +
> +        listen = mkOption {
> +          type = types.str;
> +          default = "";
> +          example = "/path/to/unix/socket";

See https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309942883
