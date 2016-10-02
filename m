From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Sun, 02 Oct 2016 23:15:30 +0000
Message-ID: <19176.rc81480453@nixpkgs.nixlore.dev>
In-Reply-To: <19176.patch.e9039c8b5acb@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.patch.e9039c8b5acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81480453
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +    };
> +
> +    workDir = mkOption {
> +      type = types.path;
> +      description = ''
> +        Working directory of opentracker
> +      '';
> +      default = "/var/empty";

This default suggests to me that opentracker won't generate any data (it will fail/crash if it tries). Given this, why would I want to change the work directory?
