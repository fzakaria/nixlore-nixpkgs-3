From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Mon, 01 Apr 2019 15:48:54 +0000
Message-ID: <58552.rc270934211@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc270691016@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc270691016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270934211
X-GitHub-Login: bricewge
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

It is actually needed; `daemon_port` is the port used for RPC while `services.deluge.web.port` is for the port for the web ui.
Now the default is not to overwrite the web ui port unless `services.deluge.web.port` is defined.
