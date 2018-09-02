From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:32:36 +0000
Message-ID: <45670.rc214550710@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214550710
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -0,0 +1,427 @@
> [...]
> +      default = 6443;
> +      type = int;
> +    };
> +
> +    serviceAccountKeyFile = mkOption {
> +      description = ''
> +        Kubernetes apiserver PEM-encoded x509 RSA private or public key file,
> +        used to verify ServiceAccount tokens. By default tls private key file

ie. `tlsKeyFile`? If so, mention it.
