From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Mon, 01 Apr 2019 15:37:07 +0000
Message-ID: <58552.rc270928770@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc270691343@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc270691343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270928770
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,9 +60,93 @@ in {
> [...]
> +          description = ''
> +            Deluge daemon port.
> +          '';
> +        };
> +
> +        listenPortRange = mkOption {
> +          type = types.listOf types.attrs;
> +          default = [ { from = 56881; to = 56889; } ];

And the default port changed.
