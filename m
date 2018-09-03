From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 13:25:47 +0000
Message-ID: <45670.rc214688948@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc214550602@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc214550602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214688948
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -0,0 +1,427 @@
> [...]
> +    extraOpts = mkOption {
> +      description = "Kubernetes apiserver extra command line options.";
> +      default = "";
> +      type = str;
> +    };
> +
> +    extraSANs = mkOption {
> +      description = "Extra x509 Subject Alternative Names to be added to the kubernetes apiserver tls cert.";

I've added an example, and extended the description with a few words. Remember, these SANs are _not_ related the special kubernetes RBAC-way-of-putting-magic-rolenames-into-x509-certs. This is just the TLS-serving cert of the apiserver. Pretty standard x509 stuff.
