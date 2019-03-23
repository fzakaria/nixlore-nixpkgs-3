From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto8: init at 8.202.08.2
Date: Sat, 23 Mar 2019 06:17:08 +0000
Message-ID: <55156.rc268384010@nixpkgs.nixlore.dev>
In-Reply-To: <55156.patch.51b8fa8167eb@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev> <55156.patch.51b8fa8167eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156#discussion_r268384010
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7196,6 +7196,11 @@ in
>          licenseAccepted = config.oraclejdk.accept_license or false;
>        });
>  
> +  corretto8 = callPackage ../development/compilers/openjdk/corretto.nix {
> +    bootjdk = bootjdk.override { version = "8"; };
> +    inherit (gnome2) GConf gnome_vfs;

Eval error here. I guess these used to be captured by `args`
