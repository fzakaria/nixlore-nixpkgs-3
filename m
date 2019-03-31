From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 31 Mar 2019 23:56:17 +0000
Message-ID: <58552.rc270692034@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270692034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,9 +60,93 @@ in {
> [...]
> +          description = ''
> +            The directory where deluge will create files.
> +          '';
> +        };
> +
> +        authFile = mkOption {
> +          type = types.nullOr types.path;
> +          default = null;

I recommend using `type = types.path` directly and not setting a default. A declarative setup requires setting this, and only in that case this option is actually used, so it can stay undefined in the stateful case. How it is now the `preStart` script will fail to evaluate when `declarative = true;` and `authFile` is unset. With this suggestion you get an error that "option was used but not defined".
