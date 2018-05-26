From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Sat, 26 May 2018 14:09:17 +0000
Message-ID: <41073.rc191049744@nixpkgs.nixlore.dev>
In-Reply-To: <41073.rc191046602@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.rc191046602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r191049744
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -205,24 +206,24 @@ in {
> [...]
> -                    successThreshold = 1;
>                      timeoutSeconds = 5;
> +                    successThreshold = 1;
> +                    failureThreshold = 5;
>                    };
> +                  args = [
> +                    "--v=2"
> +                    "--logtostderr"

@coretemp No personal preferences involved here. The yaml manifest is a copy of the upstream kube-dns manifest at: https://github.com/kubernetes/kubernetes/blob/release-1.10/cluster/addons/dns/kube-dns.yaml.base. A possible future improvement to the dns submodule could be to add more options for making these things configurable. For now though, I think it's perfectly fine to ship the upstream defaults.
