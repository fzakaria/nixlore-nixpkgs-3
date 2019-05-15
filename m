From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 15 May 2019 19:15:00 +0000
Message-ID: <50618.rc284410342@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc239439925@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc239439925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r284410342
X-GitHub-Login: dongcarl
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

@jonasnick @jb55 I'm a little confused. Does `cfg.extraConfig` do what you want? Or do you want something like a `cfg.overrideConfig` string that would discard the generated `configFile`?
