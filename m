From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 16:07:04 +0000
Message-ID: <51566.rc239511666@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239503923@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239503923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239511666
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

Order is important here I think.

Getting that right is not very easy to do with the current module system. There is a TODO since https://github.com/NixOS/nixpkgs/commit/39bffdb34c1e1f344ba350041c10d0b07deeecb0 (from 2009) to provide such hooks. I see that outside the scope of this PR.
