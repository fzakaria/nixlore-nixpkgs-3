From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: restart changed socket units
Date: Thu, 15 Nov 2018 11:22:29 +0000
Message-ID: <50340.rc233804839@nixpkgs.nixlore.dev>
In-Reply-To: <50340.patch.c282114bc48e@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev> <50340.patch.c282114bc48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340#discussion_r233804839
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
> @@ -20,28 +20,44 @@ in {
> [...]
>        socketAddress = mkOption {
>          type = types.str;
>          default = "/run/fcgiwrap.sock";
>          example = "1.2.3.4:5678";
> -        description = "Socket address. In case of a UNIX socket, this should be its filesystem path.";
> +        description = ''
> +          Socket address as defined in
> +          <citerefentry><refentrytitle>systemd.socket</refentrytitle><manvolnum>5</manvolnum></citerefentry>

that docbook though :+1:
