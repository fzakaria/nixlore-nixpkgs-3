From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 00:55:23 +0000
Message-ID: <25426.rc114458107@nixpkgs.nixlore.dev>
In-Reply-To: <25426.patch.2f73f13f9d6b@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.patch.2f73f13f9d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114458107
X-GitHub-Login: copumpkin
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

Are you not able to use the standard Go builder stuff here? All this `GOPATH` manipulation should be handled for you if you use it.
