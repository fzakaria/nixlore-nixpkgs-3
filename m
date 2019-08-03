From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Sat, 03 Aug 2019 23:17:25 +0000
Message-ID: <65861.rc310365325@nixpkgs.nixlore.dev>
In-Reply-To: <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r310365325
X-GitHub-Login: globin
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

```suggestion
        default = null;
```
