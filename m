From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Tue, 11 Feb 2020 17:10:08 +0000
Message-ID: <79846.rc377774812@nixpkgs.nixlore.dev>
In-Reply-To: <79846.r356830725@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.r356830725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r377774812
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-cli/default.nix b/pkgs/applications/networking/cluster/argocd-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> + 
> +  meta = with lib; {
> +    description = "Argo CD is a declarative, GitOps continuous delivery tool for Kubernetes";
> +    homepage = https://github.com/argoproj/argo;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ shahrukh330 ];
> +    platforms = platforms.unix;

```suggestion
```

Already set to [`platforms.all`](https://github.com/NixOS/nixpkgs/blob/d217d4c63c4acecceb12153c285014e65bd8409d/pkgs/development/go-packages/generic/default.nix#L242) which is a fit for most Go binaries.
