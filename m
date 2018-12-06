From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:57:10 +0000
Message-ID: <51566.rc239507711@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239503923@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239503923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239507711
X-GitHub-Login: zimbatm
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

Is it possible to set this from the googleOSLogin module directly instead. Ideally the PAM module would provide the interface to allow googleOSLogin to set the right settings from the outside.
