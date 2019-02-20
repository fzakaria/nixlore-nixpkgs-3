From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Wed, 20 Feb 2019 08:30:04 +0000
Message-ID: <56020.rc258376256@nixpkgs.nixlore.dev>
In-Reply-To: <56020.patch.2e75a7b51658@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev> <56020.patch.2e75a7b51658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020#discussion_r258376256
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -51,7 +51,7 @@ in rec {
>    # system configuration.
>    inherit (lib.evalModules {
>      inherit prefix check;
> -    modules = modules ++ extraModules ++ baseModules ++ [ pkgsModule ];
> +    modules = baseModules ++ extraModules ++ [ pkgsModule ] ++ modules;

what is the rational here? AFAIK `modules` don't depend on their order.
