From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 12 Dec 2018 14:12:31 +0000
Message-ID: <51566.rc241028208@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239503923@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239503923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r241028208
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -279,6 +289,11 @@ let
>            ${optionalString config.krb5.enable
>                "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
>  
> +          ${optionalString cfg.googleOsLoginAuth ''
> +            account optional ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so

I did dig deeper, and also checked back in https://github.com/GoogleCloudPlatform/compute-image-packages/issues/717.

As described there, we add the `oslogin_login.so` and `oslogin_admin.so` modules for the auth account management group at the end, and `oslogin_login.so` auth module at the beginning, with recommended upstream parameters.
