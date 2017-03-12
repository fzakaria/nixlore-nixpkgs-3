From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 02:35:31 +0000
Message-ID: <23776.rc105547288@nixpkgs.nixlore.dev>
In-Reply-To: <23776.rc105546622@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev> <23776.rc105546622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#discussion_r105547288
X-GitHub-Login: copumpkin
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

Yup, I forgot to do that, thanks
