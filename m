From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 05 Dec 2018 20:15:21 +0000
Message-ID: <51566.rc239221706@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239221706
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -77,6 +77,15 @@ let
> [...]
>        };
>  
> +      googleOsLoginAuth = mkOption {
> +        default = config.security.pam.enableGoogleOSLogin;
> +        type = types.bool;
> +        description = ''
> +          If set, the Google OS Login PAM module will be used.
> +          This only works Google Compute Engine instances.

```suggestion
          This only works on Google Compute Engine instances.
```
