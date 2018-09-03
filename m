From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 12:59:28 +0000
Message-ID: <45670.rc214682237@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc214550900@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc214550900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214682237
X-GitHub-Login: johanot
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

Is this better? https://github.com/NixOS/nixpkgs/pull/45670/commits/8e4070845a3ba422bc7e723db72b284f3beb8c86
