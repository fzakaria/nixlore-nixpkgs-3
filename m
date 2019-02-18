From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make kubernetes dns addon more configurable
Date: Mon, 18 Feb 2019 00:18:03 +0000
Message-ID: <55834.rc257531883@nixpkgs.nixlore.dev>
In-Reply-To: <55834@nixpkgs.nixlore.dev>
References: <55834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55834#discussion_r257531883
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -38,6 +38,15 @@ in {
>        type = types.int;
>      };
> 
> +    reconcileMode = mkOption {
> +      description = ''
> +        Controls the addon manager reconciliation mode for the DNS addon.
> +        See: <link xlink:href="https://github.com/kubernetes/kubernetes/blob/master/cluster/addons/addon-manager/README.md"/>

Mini-nitpick: Descriptions should end with a `.`
