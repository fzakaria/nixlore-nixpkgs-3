From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gce/create-gce.sh: rewrite using nix-shell shebang and bash
Date: Thu, 13 Apr 2017 09:02:49 +0000
Message-ID: <24869.rc111342406@nixpkgs.nixlore.dev>
In-Reply-To: <24869.rc111338803@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev> <24869.rc111338803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869#discussion_r111342406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
> @@ -1,15 +1,27 @@
> [...]
> +export TIMESTAMP
> 
>  nix-build '<nixpkgs/nixos>' \
> -   -A config.system.build.googleComputeImage --argstr system x86_64-linux -o gce --option extra-binary-caches http://hydra.nixos.org -j 10
> +   -A config.system.build.googleComputeImage \
> +   --argstr system x86_64-linux \
> +   -o gce \
> +   --option extra-binary-caches https://hydra.nixos.org \

removed
