From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 02:05:47 +0000
Message-ID: <50618.rc236029951@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc236016551@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc236016551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236029951
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +      (rpcUser: "rpcauth=${rpcUser.name}:${rpcUser.passwordHMAC}")
> +      (attrValues cfg.rpc.users)
> +    }
> +
> +    # Extra config options (from bitcoind nixos service)
> +    ${cfg.extraConfig}
> +  '';
> +  cmdlineOptions = concatMapStringsSep " " (arg: "'${arg}'") [

Convenient!
