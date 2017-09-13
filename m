From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.defaultMailServer.authPassFile: allow types.path
Date: Wed, 13 Sep 2017 06:37:39 +0000
Message-ID: <29298.rc138534797@nixpkgs.nixlore.dev>
In-Reply-To: <29298.patch.da15b5f056e1@nixpkgs.nixlore.dev>
References: <29298@nixpkgs.nixlore.dev> <29298.patch.da15b5f056e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29298#discussion_r138534797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -103,9 +103,9 @@ in
>        };
>  
>        authPassFile = mkOption {
> -        type = types.nullOr types.str;
> +        type = types.nullOr (types.either types.str types.path);
>          default = null;
> -        example = "/run/keys/ssmtp-authpass";
> +        example = /run/keys/ssmtp-authpass;

Won't this result in /run/keys/ssmtp-autpass being copied to /nix/store/... at build time? If I understand that option correctly, that would be very undesirable. (You want the file _not_ to be copied to the a world readable Nix store path.)
