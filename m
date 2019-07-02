From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 19:03:08 +0000
Message-ID: <64112.rc299638417@nixpkgs.nixlore.dev>
In-Reply-To: <64112.patch.16c394fe0f46@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.patch.16c394fe0f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299638417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,86 @@ in {
> [...]
> +          description = ''
> +            Group under which deluge runs.
> +          '';
> +        };
> +
> +        extraPackages = mkOption {
> +          type = types.listOf types.package;
> +          default = with pkgs; [ unzip gnutar xz p7zip bzip2 ];

How it's implemented now (with a `defaults = [ ... ]`), whenever the user sets a value in their own config all the defaults get cleared. To prevent this you need to set these values in the `config` section of the module.
