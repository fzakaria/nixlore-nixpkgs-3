From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: init
Date: Sun, 06 Nov 2016 03:12:33 +0000
Message-ID: <20183.rc86678128@nixpkgs.nixlore.dev>
In-Reply-To: <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
References: <20183@nixpkgs.nixlore.dev> <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20183#discussion_r86678128
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -0,0 +1,80 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = "netdata";
> +        description = "Group under which netdata runs.";
> +      };
> +
> +      configText = mkOption {
> +        type = types.nullOr types.str;

This could be made `type = types.line;` with `""` as default. Removing `nullOr` save the need for `if isNull cfg.configText then "" else "` later, and `types.lines` will provide better value merging in case the option is defined multiple times.
