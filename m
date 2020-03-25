From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 22:23:23 +0000
Message-ID: <83287.rc398206808@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397464399@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r398206808
X-GitHub-Login: aanderse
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

From taking a look the configuration file I agree, it does look quite complex! One thing you could do is add a `configFile` option, which can be used to provide the customization you are looking for.

What do you think @Infinisil?
