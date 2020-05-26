From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 26 May 2020 13:58:48 +0000
Message-ID: <79370.rc430433485@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc430426286@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc430426286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r430433485
X-GitHub-Login: kwohlfahrt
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

You mentioned in a previous comment, that you don't want to require a `dtbs` subdirectory.

Alternatively, the input to `filterDTBs`/`applyOverlays` could be changed to something like `"${cfg.kernelPackage}/dtbs"` and `"${dtbsWithSymbols}/dtbs"`, but personally I think adding the subdirectory here is cleaner.
