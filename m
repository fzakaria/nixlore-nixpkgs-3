From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump slurm, add pyslurm
Date: Thu, 13 Jul 2017 06:57:38 +0000
Message-ID: <27350.rc127140769@nixpkgs.nixlore.dev>
In-Reply-To: <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
References: <27350@nixpkgs.nixlore.dev> <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27350#discussion_r127140769
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -1,19 +1,24 @@
> [...]
> +    sha256 = "1sp4xg15jc569r6dh61svgk2fmy3ndcgr5358yryajslf1w14mzh";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  # nixos test fails to start slurmd with 'undefined symbol: slurm_job_preempt_mode'
> +  # https://groups.google.com/forum/#!topic/slurm-devel/HiltSkNiGJU

Are you sure this was the correct link? The thread mentions something about removing "-O0" from `CFLAGS`.
