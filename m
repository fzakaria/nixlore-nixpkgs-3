From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 13:51:23 +0000
Message-ID: <45670.rc214695923@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc214550900@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc214550900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214695923
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -0,0 +1,376 @@
> [...]
> +      '';
> +      default = "${config.services.cfssl.dataDir}/ca";
> +      type = str;
> +    };
> +
> +    caSpec = mkOption {
> +      description = "Certificate specification for the auto-generated CAcert.";
> +      default = {

Yes, thank you.
