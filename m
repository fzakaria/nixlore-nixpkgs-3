From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Tue, 24 Mar 2020 21:11:15 +0000
Message-ID: <83287.rc397463490@nixpkgs.nixlore.dev>
In-Reply-To: <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397463490
X-GitHub-Login: aanderse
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

Does this need to be an option? If this value is changed it will probably break the service. If this needs to be an option I suggest documenting the details behind it (such as the sysadmin needs to provision the directory the socket is in if not `/run/rtorrent`).
