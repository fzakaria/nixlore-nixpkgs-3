From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 01:50:02 +0000
Message-ID: <23776.rc105546622@nixpkgs.nixlore.dev>
In-Reply-To: <23776.patch.fe339d281bd1@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev> <23776.patch.fe339d281bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#discussion_r105546622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -1,47 +1,54 @@
> [...]
> +  )'';
>  
> -  installPhase = ''
> -    install -Dm755 ${src} $out/bin/${pname}
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -X k8s.io/minikube/pkg/version.version=${version}
> +      -X k8s.io/minikube/pkg/version.isoVersion=v1.0.7

Shouldn't we move the isoversion into a variable? It changes with almost every release.
