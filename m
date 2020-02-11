From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Tue, 11 Feb 2020 17:04:14 +0000
Message-ID: <79846.rc377771211@nixpkgs.nixlore.dev>
In-Reply-To: <79846.r356830725@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.r356830725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r377771211
X-GitHub-Login: kalbasit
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

Are you trying to pack only one binary? You can use the `subPackages` list of strings instead, such as `subPackages = [ "cmd/argocd" ];`. However, what about other binaries? Shouldn't we include all of them?
