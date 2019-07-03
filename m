From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Wed, 03 Jul 2019 01:40:40 +0000
Message-ID: <64112.rc299747162@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299638417@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299638417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299747162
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

Yeah that's what I meant.

The module system works with priorities. Only values with the highest priority get used (and merged together). By default the priority is 100, which is the case when users assign values in their configuration.nix without anything special. `mkDefault` lowers the priority to 1000, and `mkOptionDefault` lowers it to 1500. By assigning a default with `default = ` in the option, it uses the `mkOptionDefault` priority, which means these values get ignored as soon as anything with a higher priority exists, which is the case when users assign something in their config.
