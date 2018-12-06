From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 16:47:38 +0000
Message-ID: <51566.rc239527783@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239500057@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239500057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239527783
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -15,6 +15,7 @@ let
>    ldap = canLoadExternalModules && (config.users.ldap.enable && config.users.ldap.nsswitch);
>    sssd = canLoadExternalModules && config.services.sssd.enable;
>    resolved = canLoadExternalModules && config.services.resolved.enable;
> +  googleOSLogin = canLoadExternalModules && config.security.googleOSLogin.enable;

The main reason I chose to set this here is that `hostArray` cant be modified externally right now.
If we added facilities for that I'd like it if each individual module took care of it's own `nss` config.
