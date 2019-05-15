From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 15 May 2019 20:49:48 +0000
Message-ID: <50618.rc284444978@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc239439925@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc239439925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r284444978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,194 @@
> [...]
> +      (attrValues cfg.rpc.users)
> +    }
> +
> +    # Extra config options (from bitcoind nixos service)
> +    ${cfg.extraConfig}
> +  '';
> +  cmdlineOptions = escapeShellArgs [
> +    "-conf=${configFile}"

A `configFile` option is needed, which can have a default value of the auto-generated file. People can then override it with e.g. `"/etc/bitcoind.conf"` which allows them to change the config at runtime. `extraConfig` doesn't allow that because you'd still have to rebuild NixOS to apply changes.
