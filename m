From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 15:16:44 +0000
Message-ID: <41884.rc194779546@nixpkgs.nixlore.dev>
In-Reply-To: <41884.patch.8d7ea96a13ab@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.patch.8d7ea96a13ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194779546
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -48,13 +26,46 @@ in {
> [...]
>        type = types.str;
>      };
> +
> +    kube-dns = mkOption {
> +      description = "Docker image to seed for the kube-dns main container.";
> +      type = types.attrs;
> +      default = {
> +        imageName = "k8s.gcr.io/k8s-dns-kube-dns-amd64";

Does k8s run on ARM? Probably out of scope for this PR otherwise.
