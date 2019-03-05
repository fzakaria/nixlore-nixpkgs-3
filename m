From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Tue, 05 Mar 2019 12:35:41 +0000
Message-ID: <56423.rc262478069@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc262249240@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc262249240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262478069
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.unit;
> +        description = "Unit package to use.";
> +      };
> +      stateDir = mkOption {
> +        default = "/var/spool/unit";
> +        description = "Unit data directory.";

Everything connected to the web-apps, I drag in a folder /var/data/web and allow access to it only to a specific user.
