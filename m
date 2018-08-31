From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Fri, 31 Aug 2018 02:11:00 +0000
Message-ID: <45638.rc214228876@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r214228876
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,102 @@
> [...]
> +          "/tmp IN_ALL_EVENTS efg $@/$# $&"
> +        '';
> +      };
> +
> +      extraPackages = mkOption {
> +        type = types.listOf types.package;
> +        default = [];
> +        example = "[ pkgs.rsync ];";

`example = literalExample "[ pkgs.rsync ]";` (note: without the semicolon inside the string)
