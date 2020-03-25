From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:24:46 +0000
Message-ID: <83287.rc397894514@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397463490@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397463490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397894514
X-GitHub-Login: infinisil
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

You can do `readOnly = true` to not make it assignable, seems like a good use-case for this
