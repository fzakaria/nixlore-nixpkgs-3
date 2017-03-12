From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 01:49:17 +0000
Message-ID: <23776.rc105546614@nixpkgs.nixlore.dev>
In-Reply-To: <23776.patch.fe339d281bd1@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev> <23776.patch.fe339d281bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#discussion_r105546614
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -1,47 +1,54 @@
> [...]
> -  arch = if stdenv.isLinux
> -         then "linux-amd64"
> -         else "darwin-amd64";
> -  checksum = if stdenv.isLinux
> -             then "0cdcabsx5l4jbpyj3zzyz5bnzks6wl64bmzdsnk41x92ar5y5yal"
> -             else "12f3b7s5lwpvzx4wj6i6h62n4zjshqf206fxxwpwx9kpsdaw6xdi";
> +  binPath = [ kubernetes ]
> +    ++ stdenv.lib.optionals stdenv.isLinux [ kubernetes libvirt qemu docker-machine-kvm ]

kubernetes is duplicated here
