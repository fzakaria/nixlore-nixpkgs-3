From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 03 Feb 2020 21:34:49 +0000
Message-ID: <77578.rc374353866@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc371494760@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc371494760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r374353866
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -204,27 +229,48 @@ in
> [...]
> +            Options `security.acme.certs.<name>.dnsProvider` and
> +            `security.acme.certs.<name>.webroot` are mutually exclusive.
> +          '';
> +        }
> +        {
> +          assertion = cfg.email != null || all (certOpts: certOpts.email != null) certs;
> +          message = ''
> +            You must define `security.acme.certs.<name>.email` or

Just gave it a shot, lego (3.2.0) produced this error:
```
2020/02/03 21:34:22 You have to pass an account (email address) to the program using --email or -m
```
