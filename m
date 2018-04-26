From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Thu, 26 Apr 2018 07:25:16 +0000
Message-ID: <39438.rc184292317@nixpkgs.nixlore.dev>
In-Reply-To: <39438.patch.c24a7f1ada67@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev> <39438.patch.c24a7f1ada67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#discussion_r184292317
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -1,9 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "kubernetes";
> +    repo   = "minikube";
> +    rev    = "v${version}";
> +    sha256 = "1wc2gvmgb59yh0ldm2plvh6s8mvxvysrxp6w75z16ii86jmi3wr6";
> +  };
> +
> +  docker-machine-kvm2 = buildGoPackage rec {

Could you move out this expression and put it close to the `docker-machine-kvm` attribute?
