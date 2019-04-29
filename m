From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 16:41:33 +0000
Message-ID: <44086.rc279444021@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc279433469@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc279433469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r279444021
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -18,17 +18,13 @@ let
> [...]
>  {
>    options.services.paperless = {
> -    enable = mkOption {
> -      type = lib.types.bool;
> -      default = false;
> -      description = ''
> -        Enable Paperless.
> +    enable = mkEnableOption ''

Is [this](https://github.com/NixOS/nixpkgs/pull/44086/commits/d0ed820adaeb6a022f3f746b999e8e8f5ebde3b1) okay, or too tricky?
