From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 09 Sep 2020 07:31:47 +0000
Message-ID: <79370.rc485397973@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc485215509@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc485215509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r485397973
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,114 @@ with lib;
> [...]
> +          Path to .dtbo compiled overlay file.
> +        '';
> +      };
> +    };
> +  };
> +
> +  # this requires kernel package
> +  dtbsWithSymbols = pkgs.stdenv.mkDerivation {

It's considered internal (same as `compileDTS` and `filterDTBs`) as it's only useful for this module.
