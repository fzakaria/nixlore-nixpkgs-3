From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Tue, 09 Oct 2018 07:56:17 +0000
Message-ID: <48092.rc223593407@nixpkgs.nixlore.dev>
In-Reply-To: <48092.rc223584416@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev> <48092.rc223584416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#discussion_r223593407
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,39 +1,39 @@
> [...]
> +    # want DeepCopyObject() "k8s.io/apimachinery/pkg/runtime".Object
> +    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/kubernetes/vendor
> +    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/apiextensions-apiserver/vendor
>  
> -  buildPhase = ''
> -    mkdir -p $out/bin
> +    # this is part two of the hack to get buildGoPackage to output to the standard $out folder
> +    export bin=$out

Is bin the right thing? Maybe it is, but `stdenv` uses $out by default normally right? I had a weird issue where the stuff I put in `$out` didn't end up in `result-bin`
