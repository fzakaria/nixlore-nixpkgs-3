From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 13:10:11 +0000
Message-ID: <25426.rc114539263@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114458107@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114458107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114539263
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/dns.nix b/pkgs/applications/networking/cluster/kubernetes/dns.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    export GOPATH="$(pwd)/.gopath"
> +    mkdir $GOPATH
> +    ln -s $(pwd)/vendor $GOPATH/src
> +    mkdir $GOPATH/src/k8s.io/dns
> +    ln -s $(pwd)/cmd $GOPATH/src/k8s.io/dns/cmd
> +    ln -s $(pwd)/pkg $GOPATH/src/k8s.io/dns/pkg
> +    go build -o kube-dns ./cmd/kube-dns

yeah, I tried with build go package function, and after a while I gave up, it did not found any of the dependencies, also tried with go2nix, got 404 errors for dependencies
