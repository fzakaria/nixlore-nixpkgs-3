From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 28 Jun 2020 10:18:46 +0000
Message-ID: <79370.rc446631235@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc430426286@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc430426286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r446631235
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,114 @@ with lib;
> [...]
> +  };
> +
> +  filterDTBs = src: if isNull cfg.filter
> +    then "${src}/dtbs"
> +    else
> +      pkgs.runCommand "dtbs-filtered" {} ''
> +        mkdir -p $out
> +        cd ${src}

Thanks, good catch! Juggling many things I sometimes forget what I did before :| Addressed.
