From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Sun, 25 Oct 2020 08:39:47 +0000
Message-ID: <35536.rc511565870@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r511565870
X-GitHub-Login: nlewo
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

The  `lib.hasPrefix` would be more explicit.
