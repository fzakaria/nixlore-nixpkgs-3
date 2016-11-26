From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Infinoted service: create service
Date: Sat, 26 Nov 2016 00:04:45 +0000
Message-ID: <20690.rc89662355@nixpkgs.nixlore.dev>
In-Reply-To: <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev> <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690#discussion_r89662355
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
> @@ -124,33 +125,34 @@ in {
> [...]
>  
>          serviceConfig = {
>            Type = "simple";
>            Restart = "always";
>            ExecStart = "${cfg.package}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStartPre = "+" + pkgs.writeScript "infinoted-setup" ''

I believe  you'll need `PermissionsStartOnly` for this to work, otherwise it'll run as `User`. Also, I suggest going back to using `preScript`, it should expand to something more or less like this, just neater to read.
