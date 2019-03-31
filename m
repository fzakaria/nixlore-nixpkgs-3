From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 31 Mar 2019 23:42:39 +0000
Message-ID: <58552.rc270691343@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270691343
X-GitHub-Login: infinisil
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

This also doesn't need an option, the user can set it through `coreConf.listen_ports = [ 56881 56889 ]`. And btw, it doesn't look like those are the defaults, my daemon uses `6881-6891` as the default
