From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Fri, 28 Aug 2020 12:19:39 +0000
Message-ID: <86225.rc479221393@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r479221393
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +    services.proxychains = {
> +
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable to install proxychains configuration..
> +        '';

Why not use `mkEnableOption` ?
