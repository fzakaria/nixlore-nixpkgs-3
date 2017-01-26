From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: ipfs: separate system units, add offline mode
Date: Thu, 26 Jan 2017 22:53:09 +0000
Message-ID: <22180.rc98111945@nixpkgs.nixlore.dev>
In-Reply-To: <22180.patch.123dd9f4e748@nixpkgs.nixlore.dev>
References: <22180@nixpkgs.nixlore.dev> <22180.patch.123dd9f4e748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22180#discussion_r98111945
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -104,31 +104,73 @@ in
> [...]
> +      path  = [ pkgs.ipfs ];
> +
> +      serviceConfig = {
> +        ExecStart = "${ipfs}/bin/ipfs daemon ${ipfsFlags}";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Restart = "on-failure";
> +        RestartSec= 1;

missing space
