From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 13:37:40 +0000
Message-ID: <41884.rc194740228@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194716248@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194716248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194740228
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -265,7 +266,7 @@ in {
>            to members of the cluster. This address must be reachable by the rest
>            of the cluster.
>          '';
> -        default = null;
> +        default = cfg.apiserver.bindAddress;

Since advertising a service at 0.0.0.0 is practically impossible I was curious about what IP is advertised to cluster members if this is specified or as your quote says if fallen back to.

Someone had already done the code digging: https://github.com/kubernetes/kubernetes/issues/58686#issuecomment-360677218

* [If not set or unspecified it will default to the secure external interface](https://github.com/kubernetes/apiserver/blob/d955b8a826dde3566e9dc4a51493b4afc1b51a7b/pkg/server/options/server_run_options.go#L77-L78)
* [0.0.0.0 is considered unspecified](https://golang.org/src/net/ip.go?h=IsUnspecified#L113)

I don't know if we can easily reproduce `secure.DefaultExternalAddress()` which is part of the fallback mechanism. To me it seems sensible to leave the default at `null` and thereby let the kube-apiserver figure it out, while providing the option to set it if needed. Do you see any difficulty with that option?
