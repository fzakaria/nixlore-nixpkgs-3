From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Tue, 22 Dec 2026 14:48:25 +0000
Message-ID: <596832.rc5018982797@nixpkgs.nixlore.dev>
In-Reply-To: <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5018982797
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222144825.9gIRU7Uq3Cdb9wSP1ZXzqepNh-rrPxaTw3t60okmxZQ@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -12,6 +12,23 @@ let
>  
>    login = (cfg.rpc.user != null && cfg.rpc.password != null);
>  
> +  # Everything monerod ever writes - the generated config, the chain and, since

I would just deprecate `dataDir`, so we don't have to worry about all these edge cases.
If someone wants to hold the blockchain on a different disk or location they can always just (bind) mount it at /var/lib/monero.
