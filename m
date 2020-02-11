From: "shahrukh330" <shahrukh330@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Tue, 11 Feb 2020 21:24:51 +0000
Message-ID: <79846.rc377907742@nixpkgs.nixlore.dev>
In-Reply-To: <79846.rc377771211@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.rc377771211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r377907742
X-GitHub-Login: shahrukh330
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-cli/default.nix b/pkgs/applications/networking/cluster/argocd-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cd go/src/${goPackagePath}
> +    packr
> +    go build cmd/argocd/main.go
> +  '';
> +
> +  installPhase = ''
> +    install -D main $bin/bin/argocd
> +  '';

Added all binaries specified in make file.
