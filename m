From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Tue, 11 Feb 2020 17:08:45 +0000
Message-ID: <79846.rc377774007@nixpkgs.nixlore.dev>
In-Reply-To: <79846.r356830725@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.r356830725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r377774007
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-cli/default.nix b/pkgs/applications/networking/cluster/argocd-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    install -D main $bin/bin/argocd
> +  '';
> + 
> +  meta = with lib; {
> +    description = "Argo CD is a declarative, GitOps continuous delivery tool for Kubernetes";
> +    homepage = https://github.com/argoproj/argo;

```suggestion
    homepage = "https://github.com/argoproj/argo";
```

:point_right: https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md
