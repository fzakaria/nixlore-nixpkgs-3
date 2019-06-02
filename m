From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Sun, 02 Jun 2019 17:09:01 +0000
Message-ID: <62317.rc289650352@nixpkgs.nixlore.dev>
In-Reply-To: <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r289650352
X-GitHub-Login: fpletz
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

You could remove `options.security.pam.enableSSHAgentAuth` and use `mkRemovedOptionModule` with the text of this assertion instead. Less code. :)
