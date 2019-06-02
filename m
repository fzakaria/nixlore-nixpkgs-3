From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Sun, 02 Jun 2019 17:54:16 +0000
Message-ID: <62317.rc289651759@nixpkgs.nixlore.dev>
In-Reply-To: <62317.rc289650352@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.rc289650352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r289651759
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -719,6 +746,14 @@ in
> [...]
>  
> +    assertions = [
> +      { assertion = !config.security.pam.enableSSHAgentAuth;
> +        message = ''
> +          This option has been deprecated due to a security vunerability. Read
> +          the 19.09 release notes for more informations and the replacing options.
> +        ''; }
> +    ];

I wish I could but I need `assertion` because it `throw`, `mkRemovedOptionModule` only add a warnings which doesn't:
https://github.com/NixOS/nixpkgs/blob/f71206190fd462d6d592ad846f8de2e3047d5026/lib/modules.nix#L592-L602
I don't want someone to be locked out of their systems because of the breaking change.
