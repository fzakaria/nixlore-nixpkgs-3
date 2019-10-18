From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rngd: Start early during boot and encrypted swap entropy fix
Date: Fri, 18 Oct 2019 16:56:51 +0000
Message-ID: <71302.rc336584889@nixpkgs.nixlore.dev>
In-Reply-To: <71302.rc336569408@nixpkgs.nixlore.dev>
References: <71302@nixpkgs.nixlore.dev> <71302.rc336569408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71302#discussion_r336584889
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/rngd.nix b/nixos/modules/security/rngd.nix
> @@ -39,12 +39,12 @@ in
> [...]
>  
> +      unitConfig.DefaultDependencies = false;
>        serviceConfig = {
>          ExecStart = "${pkgs.rng-tools}/sbin/rngd -f"
>            + optionalString cfg.debug " -d";
>          NoNewPrivileges = true;
>          PrivateNetwork = true;
> -        PrivateTmp = true;

Added the explanation in the code.
