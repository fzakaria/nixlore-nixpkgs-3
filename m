From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Sun, 04 Aug 2019 10:54:25 +0000
Message-ID: <65861.rc310381620@nixpkgs.nixlore.dev>
In-Reply-To: <65861.rc310365325@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.rc310365325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r310381620
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -4,10 +4,21 @@ with lib;
> [...]
>  in {
>    options = {
>      services.throttled = {
>        enable = mkEnableOption "fix for Intel CPU throttling";
> +
> +      customConfig = mkOption {
> +        type = types.nullOr types.str;
> +        default = "";

:+1:
