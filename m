From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:08:38 +0000
Message-ID: <83287.rc397882149@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397464399@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397882149
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +      type = types.str;
> +      default = "/run/rtorrent/rpc.sock";
> +      description = ''
> +        RPC socket path.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

I'll add some common settings but I think I should still keep this `extraConfig` because rtorrent configs can be very complex including some shell scripting and defining custom commands.
