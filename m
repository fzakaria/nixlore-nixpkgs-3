From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gce/create-gce.sh: rewrite using nix-shell shebang and bash
Date: Thu, 13 Apr 2017 08:59:21 +0000
Message-ID: <24869.rc111341765@nixpkgs.nixlore.dev>
In-Reply-To: <24869.rc111338803@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev> <24869.rc111338803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869#discussion_r111341765
X-GitHub-Login: dezgeg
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

Isn't this option legacy, AFAIK hydra.nixos.org doesn't serve anything anymore.
