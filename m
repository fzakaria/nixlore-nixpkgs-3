From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:05:12 +0000
Message-ID: <83287.rc397879632@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397463490@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397463490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397879632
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

The idea was to access its value from another module since I'm also writing a `rutorrent` module (a web frontend for rtorrent). But there is probably a way to have an attribute accessible while not being an option, is there ? Or I could even hard-code it on both ends. The only use case for a different unix socket path would be to run multiple instances but I don't think that's possible given the way this module is made.

I was also thinking about adding a way to configure rpc through tcp socket. You can configure rtorrent's rpc either way but since it doesn't provide authentification you always end up adding auth with nginx as a proxy. I don't see why someone would want to run rtorrent and nginx on different servers or containers so I think a unix socket is enough. But maybe I shouldn't be making such assumptions and provide mutually exclusive options for both.
