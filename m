From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixops-dns: init
Date: Mon, 12 Feb 2018 12:51:43 +0000
Message-ID: <34511.rc167545347@nixpkgs.nixlore.dev>
In-Reply-To: <34511.rc167396577@nixpkgs.nixlore.dev>
References: <34511@nixpkgs.nixlore.dev> <34511.rc167396577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34511#discussion_r167545347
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

There should be an option to disable dnsmasq in the nixops-dns module to make it less opinionated. Also it is a sane default some other people maybe prefer to run `unbound` or `knot-resolver` instead.
