From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metrics.nix: add a metrick for the current number of packages as seen by nix-env
Date: Sun, 11 Nov 2018 01:31:16 +0000
Message-ID: <49863.rc232471564@nixpkgs.nixlore.dev>
In-Reply-To: <49863.patch.9d35a02dab86@nixpkgs.nixlore.dev>
References: <49863@nixpkgs.nixlore.dev> <49863.patch.9d35a02dab86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49863#discussion_r232471564
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -49,6 +49,9 @@ runCommand "nixpkgs-metrics"
>      run nix-env.qa nix-env -f ${nixpkgs} -qa
>      run nix-env.qaDrv nix-env -f ${nixpkgs} -qa --drv-path --meta --xml
> 
> +    num=$(nix-env -f ${nixpkgs} -qa --drv-path --meta --xml | grep '<item ' | wc -l)
> +    echo "nix-env.qaDrv.number $num" >> $out/nix-support/hydra-metrics

How about just `nix-env -f ${nixpkgs} -qa | wc -l`

Also, I'd prefer the name "count" instead of "number"
