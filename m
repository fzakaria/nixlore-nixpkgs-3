From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-compute-image: don't use <nixpkgs>
Date: Thu, 24 Jan 2019 14:30:40 +0000
Message-ID: <54539.rc250626895@nixpkgs.nixlore.dev>
In-Reply-To: <54539.r196056626@nixpkgs.nixlore.dev>
References: <54539@nixpkgs.nixlore.dev> <54539.r196056626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54539#discussion_r250626895
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -1,5 +1,5 @@
>  { ... }:
> 
>  {
> -  imports = [ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ];
> +  imports = [ ./google-compute-image.nix ];

I think this simply acts as a template copied into the image to `/etc/nixos/configuration.nix`, so using `<nixpkgs>` here should be fine and required, shouldn't it?
