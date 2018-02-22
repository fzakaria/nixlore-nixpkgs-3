From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: properly disable sound by default, if stateVersion > 18.03
Date: Thu, 22 Feb 2018 22:06:08 +0000
Message-ID: <35366.rc170108492@nixpkgs.nixlore.dev>
In-Reply-To: <35366.patch.f0816cf0110a@nixpkgs.nixlore.dev>
References: <35366@nixpkgs.nixlore.dev> <35366.patch.f0816cf0110a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35366#discussion_r170108492
X-GitHub-Login: fpletz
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

Not sure about this in combination with `defaultText`, but this might cause a rebuild of the NixOS manual. Have you checked that?
