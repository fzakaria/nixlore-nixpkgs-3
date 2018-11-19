From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Mon, 19 Nov 2018 18:05:49 +0000
Message-ID: <50762.rc234723951@nixpkgs.nixlore.dev>
In-Reply-To: <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r234723951
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -41,6 +45,22 @@ in
>          '';
>        };
>  
> +      restrictDefault = mkOption {
> +        type = types.listOf types.str;
> +        description = ''
> +          The restriction flags to be set by default.

Can you briefly summarize here what we our default value does?
