From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Thu, 23 Jan 2020 22:02:04 +0000
Message-ID: <78038.rc370378491@nixpkgs.nixlore.dev>
In-Reply-To: <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r370378491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,70 @@
> [...]
> +      '';
> +    };
> +    extraOptions = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = ''
> +        Extra options to pass to VictoriaMetrics. See the <link
> +        xlink:href="https://github.com/VictoriaMetrics/VictoriaMetrics/blob/master/README.md">README</link>

Something to keep in mind is that such named links aren't visible in the man pages. So I generally suggest to use unnamed links (`<link xlink:href="https://example.com"/>`) instead
