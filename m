From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:39:27 +0000
Message-ID: <51566.rc239500057@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.04f3562fc46a@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.04f3562fc46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239500057
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -15,6 +15,7 @@ let
>    ldap = canLoadExternalModules && (config.users.ldap.enable && config.users.ldap.nsswitch);
>    sssd = canLoadExternalModules && config.services.sssd.enable;
>    resolved = canLoadExternalModules && config.services.resolved.enable;
> +  googleOSLogin = canLoadExternalModules && config.security.googleOSLogin.enable;

I'm not sure on why some modules seem to set this here, and some from their module itself. Any pointers?
