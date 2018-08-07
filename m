From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: Wait for daemon to stop
Date: Tue, 07 Aug 2018 19:44:59 +0000
Message-ID: <44631.rc208361435@nixpkgs.nixlore.dev>
In-Reply-To: <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
References: <44631@nixpkgs.nixlore.dev> <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44631#discussion_r208361435
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -18,6 +18,16 @@ let
>      (boolFlag "secure" cfg.secure)
>      (boolFlag "noupnp" cfg.noUPnP)
>    ];
> +  stopScript = pkgs.writeScript "terraria-stop" ''
> +    #!${pkgs.stdenv.shell}

I think `pkgs.runtimeShell` might be more appropriate, at least in concept.
