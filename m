From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metrics: fixup sed expr to work with Nix 2
Date: Tue, 13 Mar 2018 14:59:55 +0000
Message-ID: <36896.rc174163744@nixpkgs.nixlore.dev>
In-Reply-To: <36896.patch.5eb07e23966a@nixpkgs.nixlore.dev>
References: <36896@nixpkgs.nixlore.dev> <36896.patch.5eb07e23966a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36896#discussion_r174163744
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -35,7 +35,7 @@ runCommand "nixpkgs-metrics"
>        [[ -n $x ]] || exit 1
>        echo "$name.allocations $x B" >> $out/nix-support/hydra-metrics
>  
> -      x=$(sed -e 's/.*values allocated: \([0-9]\+\) .*/\1/ ; t ; d' stats)
> +      x=$(sed -e 's/.*values allocated bytes: \([0-9]\+\).*/\1/ ; t ; d' stats)

I think this was supposed to be `values allocated count`, not bytes: https://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-charts
