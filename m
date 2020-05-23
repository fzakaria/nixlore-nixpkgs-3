From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm3: init at 3.0.0 (help wanted)
Date: Sat, 23 May 2020 08:46:36 +0000
Message-ID: <73916.rc429528092@nixpkgs.nixlore.dev>
In-Reply-To: <73916.patch.4cb8d7e40e7e@nixpkgs.nixlore.dev>
References: <73916@nixpkgs.nixlore.dev> <73916.patch.4cb8d7e40e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73916#discussion_r429528092
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm3/default.nix b/pkgs/applications/networking/cluster/helm3/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # have DeepCopyObject() "k8s.io/kubernetes/vendor/k8s.io/apimachinery/pkg/runtime".Object
> +    # want DeepCopyObject() "k8s.io/apimachinery/pkg/runtime".Object
> +    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/kubernetes/vendor
> +    rm -rf $NIX_BUILD_TOP/go/src/k8s.io/apiextensions-apiserver/vendor
> +  ''; 
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/kubernetes/helm;

https://github.com/NixOS/rfcs/pull/45

Please quote the url.
