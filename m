From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 20:51:47 +0000
Message-ID: <41884.rc194884713@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194779546@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194779546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194884713
X-GitHub-Login: johanot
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

Haven't tested on other archs. At least now you can configure another image íf you want to :) Before this change, the image details were hardcoded.
