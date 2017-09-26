From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Tue, 26 Sep 2017 04:07:57 +0000
Message-ID: <29577.rc140953323@nixpkgs.nixlore.dev>
In-Reply-To: <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev> <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#discussion_r140953323
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
> @@ -0,0 +1,77 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        EnvironmentFile = environment;
> +        ExecStart = "${pkgs.icinga2}/bin/icinga2 daemon -d";
> +        ExecReload = "${pkgs.icinga2}/lib/icinga2/safe-reload ${environment}";
> +        PIDFile = "/var/run/icinga2/icinga2.pid";

You should use ```RuntimeDirectory = "icinga2";``` to have ```/run/icinga2``` created for you.
