From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:41:15 +0000
Message-ID: <83287.rc397908024@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397463490@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397463490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397908024
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to open the firewall for the port in <option>services.rtorrent.port</option>.
> +      '';
> +    };
> +
> +    rpcSocket = mkOption {

Thanks, I think this should be enough unless someone has a use case for rpc through tcp socket.
