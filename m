From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Sat, 09 Nov 2019 10:55:16 +0000
Message-ID: <71328.rc344439108@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r344439108
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -564,6 +575,21 @@ in
> [...]
> +            networkNamespace = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;
> +              example = "physical";
> +              description = ''
> +                The name of the network namespace that the container will be
> +                started with. The namespace must have already been created
> +                (e.g. with <literal>networking.namespaces</literal> or

I think here (and elsewhere) you might want use the `<option>` tag, but I've seen `<literal>` used too, so it's pretty confusing.
