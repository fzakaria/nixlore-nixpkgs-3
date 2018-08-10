From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 10 Aug 2018 23:28:58 +0000
Message-ID: <44842.rc209405647@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209244697@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209244697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r209405647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +      groups.zeronet.gid = config.ids.gids.zeronet;
> +
> +      users.zeronet = {
> +        description = "zeronet service user";
> +        home = cfg.dataDir;
> +        createHome = true;
> +        group = "zeronet";
> +        extraGroups = mkIf cfg.tor [ "tor" ];

Something like that, read https://zeronet.readthedocs.io/en/latest/faq/#how-to-use-zeronet-with-tor and below.
