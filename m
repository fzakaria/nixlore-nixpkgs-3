From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Thu, 06 Dec 2018 12:49:03 +0000
Message-ID: <50618.rc239439925@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r239439925
X-GitHub-Login: jonasnick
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

Would it be useful to add a configFile option instead of having to use the configFile created in this module? In my case I'd like to be able to start bitcoind with a writeable config.
