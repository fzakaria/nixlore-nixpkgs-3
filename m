From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixops-dns: init
Date: Sat, 10 Feb 2018 11:37:00 +0000
Message-ID: <34511.rc167396577@nixpkgs.nixlore.dev>
In-Reply-To: <34511.patch.56b6a52c8859@nixpkgs.nixlore.dev>
References: <34511@nixpkgs.nixlore.dev> <34511.patch.56b6a52c8859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34511#discussion_r167396577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
> @@ -0,0 +1,67 @@
> [...]
> +      enable = true;
> +      resolveLocalQueries = true;
> +      servers = [
> +        "/${cfg.domain}/127.0.0.1#5300"
> +      ];
> +      extraConfig = ''
> +        bind-interfaces
> +        listen-address=127.0.0.1

Would it not make more sense to set `listenAddress` to port 53 and give the service `cap_net_bind_service` capability to bind privileged ports? You can take a look at the caddy service on how to do this.
