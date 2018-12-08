From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 08 Dec 2018 09:00:05 +0000
Message-ID: <50618.rc239998755@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc239439925@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc239439925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r239998755
X-GitHub-Login: jb55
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

agreed, one-off reindexing is kind of annoying when it's in your declarative config
