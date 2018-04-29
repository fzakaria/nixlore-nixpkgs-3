From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: create switch for package.
Date: Sun, 29 Apr 2018 18:54:23 +0000
Message-ID: <39681.rc184891610@nixpkgs.nixlore.dev>
In-Reply-To: <39681.patch.c3dba0b7a79c@nixpkgs.nixlore.dev>
References: <39681@nixpkgs.nixlore.dev> <39681.patch.c3dba0b7a79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39681#discussion_r184891610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -130,16 +136,16 @@ in
>  
>      # The user tools that talk to `gnunetd' should come from the same source,
>      # so install them globally.
> -    environment.systemPackages = [ pkgs.gnunet ];
> +    environment.systemPackages = [ config.services.gnunet.package ];

Please use `cfg` instead of `config.services.gnunet`.
