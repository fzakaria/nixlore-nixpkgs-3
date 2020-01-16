From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: allow configuring cfssl API server SANs
Date: Thu, 16 Jan 2020 23:56:59 +0000
Message-ID: <74094.rc367709734@nixpkgs.nixlore.dev>
In-Reply-To: <74094.patch.96e561941572@nixpkgs.nixlore.dev>
References: <74094@nixpkgs.nixlore.dev> <74094.patch.96e561941572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74094#discussion_r367709734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -66,6 +67,14 @@ in
>        type = bool;
>      };
>  
> +    cfsslAPIExtraSANs = mkOption {
> +      description = ''
> +        Extra x509 Subject Alternative Names to be added to the cfssl API webserver TLS cert.
> +      '';
> +      default = [];

An example would be nice
