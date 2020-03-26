From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:34:51 +0000
Message-ID: <83438.rc398803238@nixpkgs.nixlore.dev>
In-Reply-To: <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r398803238
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,471 @@
> [...]
> +      ];
> +
> +      serviceConfig = dcServiceConfig // {
> +        TimeoutStartSec = "6min"; # due to discourse-pre
> +        ExecStart = "${cfg.package}/share/discourse/bin/unicorn -E production -c ${dataDir}/config/unicorn.conf.rb";
> +        ExecStartPre =
> +          let
> +            script = pkgs.writeScript "discourse-pre" ''

Check out `writeShellScript`  & also consider `set -e`?
