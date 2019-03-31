From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 31 Mar 2019 23:33:50 +0000
Message-ID: <58552.rc270691016@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270691016
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,9 +60,93 @@ in {
> [...]
> +          <option>services.deluge.auth</option> will be
> +          applied.
> +        '';
>        };
> 
> -      deluge.web.enable = mkEnableOption "Deluge Web daemon";
> +        port = mkOption {
> +        type = types.ints.u16;

No need to introduce a separate option for this, it is already in `core.conf` as `daemon_port`. And again, setting this to a default would override the one in `core.conf`, which might be stateful, so we can't do that.
