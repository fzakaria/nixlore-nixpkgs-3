From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: properly disable sound by default, if stateVersion > 18.03
Date: Fri, 23 Feb 2018 00:29:59 +0000
Message-ID: <35366.rc170135992@nixpkgs.nixlore.dev>
In-Reply-To: <35366.rc170108492@nixpkgs.nixlore.dev>
References: <35366@nixpkgs.nixlore.dev> <35366.rc170108492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35366#discussion_r170135992
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -21,7 +21,8 @@ in
>  
>        enable = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = !versionAtLeast config.system.stateVersion "18.03";

I did not check that. But if does cause a rebuild
- it doesn't really matter, as its just a single rebuild per release,
- its a bug that can surely be fixed.
