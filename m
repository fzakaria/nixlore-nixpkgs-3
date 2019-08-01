From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Thu, 01 Aug 2019 23:12:46 +0000
Message-ID: <65706.rc309931210@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309931003@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309931003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309931210
X-GitHub-Login: Mic92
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

Nevermind. This was the case before already...
