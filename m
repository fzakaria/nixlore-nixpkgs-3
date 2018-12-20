From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: migrate to using buildGoPackage
Date: Thu, 20 Dec 2018 17:37:35 +0000
Message-ID: <52572.rc243358035@nixpkgs.nixlore.dev>
In-Reply-To: <52572.patch.e4bc05f46044@nixpkgs.nixlore.dev>
References: <52572@nixpkgs.nixlore.dev> <52572.patch.e4bc05f46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52572#discussion_r243358035
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -71,16 +74,12 @@ in stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> -    mkdir -p "$out/bin"
> -    cp -a "_output/local/bin/$(go env GOOS)/$(go env GOARCH)/"* "$out/bin/"
> +    mkdir -p $bin/bin $out
> +    cp -a "_output/local/bin/$(go env GOOS)/$(go env GOARCH)/"* "$bin/bin/"
>      install -D -t "$out/etc/bash_completion.d" contrib/completions/bash/*
>      install -D -t "$out/share/zsh/site-functions" contrib/completions/zsh/*

I would also put that in `$bin` so "${openshift}//share/zsh/site-functions" works as expected.
