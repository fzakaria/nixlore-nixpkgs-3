From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: fix default defaults/examples, add assertions
Date: Wed, 31 Jan 2018 22:59:46 +0000
Message-ID: <34470.rc165214745@nixpkgs.nixlore.dev>
In-Reply-To: <34470.patch.c2fa5f172922@nixpkgs.nixlore.dev>
References: <34470@nixpkgs.nixlore.dev> <34470.patch.c2fa5f172922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34470#discussion_r165214745
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -26,9 +26,9 @@ in
>          };
>  
>          locker = mkOption {
> -          default = "xlock"; # default according to `man xautolock`
> -          example = "i3lock -i /path/to/img";
> -          type = types.string;
> +          default = "${pkgs.xlockmore}/bin/xlock"; # default according to `man xautolock`
> +          example = "${pkgs.i3lock}/bin/i3lock -i /path/to/img";

Using the `literalExample` function would make sense here. Otherwise it will put the store path into the manual.
