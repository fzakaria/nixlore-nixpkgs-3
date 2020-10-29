From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Thu, 29 Oct 2020 22:23:17 +0000
Message-ID: <35536.rc514601786@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc511565870@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc511565870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r514601786
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,90 @@ let
>    dovecotPkg = pkgs.dovecot;
>  
>    baseDir = "/run/dovecot2";
> -  stateDir = "/var/lib/dovecot";
> +
> +  sieveToPath = text:
> +    if isString text && builtins.substring 0 2 text == "/*"

done.
