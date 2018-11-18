From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sun, 18 Nov 2018 23:25:35 +0000
Message-ID: <50618.rc234467821@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r234467821
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,181 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.services.bitcoind = {
> +      description = "Bitcoin daemon";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        if ! test -e ${cfg.dataDir}; then

Since it is user-configurable adding quotes around `dataDir` would make sense.
