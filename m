From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Tue, 29 Oct 2019 20:44:09 +0000
Message-ID: <62317.rc340315094@nixpkgs.nixlore.dev>
In-Reply-To: <62317.rc289650352@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.rc289650352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r340315094
X-GitHub-Login: infinisil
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

Since https://github.com/NixOS/nixpkgs/pull/69419 `mkRemovedOptionModule` throws, so it should be usable for this now
