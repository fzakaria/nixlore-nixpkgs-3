From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 21:28:43 +0000
Message-ID: <64112.rc299692639@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299638417@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299638417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299692639
X-GitHub-Login: davidtwco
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

I'm not quite sure I understand, but I've made a change, so let me know if that wasn't what you meant.
