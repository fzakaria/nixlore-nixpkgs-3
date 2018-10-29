From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: module to enable darkhttpd
Date: Mon, 29 Oct 2018 09:33:59 +0000
Message-ID: <48036.rc228851466@nixpkgs.nixlore.dev>
In-Reply-To: <48036.patch.c876affce025@nixpkgs.nixlore.dev>
References: <48036@nixpkgs.nixlore.dev> <48036.patch.c876affce025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r228851466
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -0,0 +1,85 @@
> [...]
> +        Address to listen on.
> +        Pass `all` to listen on all interfaces.
> +      '';
> +    };
> +
> +    package = mkOption {
> +      default = pkgs.darkhttpd;
> +      type = package;

I'd actually rather not have this option. In general, the package can already be overridden with overlays, whose only disadvantage is that you can't override the package *only* for this module, it always happens for the whole system. This can be a problem when you e.g. want to override `pkgs.curl`, which has lots of dependents, so it would rebuild a whole lot, which doesn't apply to `darkhttpd`.

Every option increases evaluation time, so I'd rather have this be used for options that allow you to do something you couldn't otherwise do.
