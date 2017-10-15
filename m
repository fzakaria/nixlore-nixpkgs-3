From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Sun, 15 Oct 2017 20:07:20 +0000
Message-ID: <30434.rc144730222@nixpkgs.nixlore.dev>
In-Reply-To: <30434.rc144729998@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev> <30434.rc144729998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#discussion_r144730222
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -109,32 +133,44 @@ in {
> [...]
>      sha256 = "1v2ylzp34ijyhcxyh5p6i0cwawwbbdhni2l5l4qm21s1cx9ish88";
> +    gcc = gcc49;
>    };
>  
>    cudatoolkit8 = common {
>      version = "8.0.61";
> -    url = https://developer.nvidia.com/compute/cuda/8.0/Prod2/local_installers/cuda_8.0.61_375.26_linux-run;
> +    url = "https://developer.nvidia.com/compute/cuda/8.0/Prod2/local_installers/cuda_8.0.61_375.26_linux-run";

I semi-conciously replace instances of unquoted URLs to quoted ones because my terminal sees `;` as a part of URL otherwise and doesn't allow me to open it with a click.
