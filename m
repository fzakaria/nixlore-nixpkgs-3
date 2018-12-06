From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:48:39 +0000
Message-ID: <51566.rc239503923@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239503923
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

Rules borrowed from [google_oslogin_control](https://github.com/GoogleCloudPlatform/compute-image-packages/blob/master/google_compute_engine_oslogin/bin/google_oslogin_control) - somebody deeper into pam should definitely take a look on that.
