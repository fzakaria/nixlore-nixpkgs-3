From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Wed, 06 Mar 2019 14:59:29 +0000
Message-ID: <56423.rc262978254@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262978254
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +        description = "Unit data directory.";
> +      };
> +      logDir = mkOption {
> +        default = "/var/log/unit";
> +        description = "Unit log directory.";
> +      };
> +      config = mkOption {
> +        type = types.lines;

Oh and even another thing: The type should be `types.str`. `types.lines` would merge multiple definitions, which doesn't work for json.
