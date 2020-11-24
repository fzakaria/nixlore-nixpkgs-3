From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Tue, 24 Nov 2020 22:07:53 +0000
Message-ID: <83219.rc529920417@nixpkgs.nixlore.dev>
In-Reply-To: <83219.patch.9b61706ef4b4@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev> <83219.patch.9b61706ef4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#discussion_r529920417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20249,7 +20249,11 @@ in
> [...]
>    linkerd = callPackage ../applications/networking/cluster/linkerd { };
>  
> -  kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
> +  kubernetes-helm = kubernetes-helm3;
> +
> +  kubernetes-helm2 = callPackage ../applications/networking/cluster/helm2 { };
> +
> +  kubernetes-helm3 = callPackage ../applications/networking/cluster/helm3 { };

```suggestion
  kubernetes-helm2 = callPackage ../applications/networking/cluster/helm2 { };
  kubernetes-helm3 = callPackage ../applications/networking/cluster/helm3 { };
```

And please move the alias to aliases.nox.
