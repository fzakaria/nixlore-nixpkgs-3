From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sat, 26 Sep 2020 09:10:40 +0000
Message-ID: <63899.rc495435899@nixpkgs.nixlore.dev>
In-Reply-To: <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r495435899
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +  config=
> +    let
> +      cfg = config.programs.kdeconnect;
> +    in mkIf cfg.enable {
> +      environment.systemPackages = [cfg.package];
> +      networking.firewall = rec {
> +        allowedTCPPortRanges = [{ from = 1714; to = 1764;}];

Space before `}`.
