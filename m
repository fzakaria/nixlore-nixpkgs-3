From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 09 Apr 2020 15:15:03 +0000
Message-ID: <79840.rc406279107@nixpkgs.nixlore.dev>
In-Reply-To: <79840.patch.3c551848bed7@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.patch.3c551848bed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r406279107
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -12,7 +12,7 @@ let
>    # command-line to launch oauth2_proxy.
>    providerSpecificOptions = {
>      azure = cfg: {
> -      azure.tenant = cfg.azure.tenant;
> +      azure-tenant-string = cfg.azure.tenant;

I don't think this option is called azure-tenant-string. (https://github.com/oauth2-proxy/oauth2-proxy/blob/c7bfbdecef0a724b5bc752607edd4257928ddd40/main.go#L65)
