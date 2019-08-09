From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add support for cmt (Chromium Multitouch drivers), custom drivers for chromebooks.
Date: Fri, 09 Aug 2019 03:05:32 +0000
Message-ID: <66195.rc312315165@nixpkgs.nixlore.dev>
In-Reply-To: <66195.r272926472@nixpkgs.nixlore.dev>
References: <66195@nixpkgs.nixlore.dev> <66195.r272926472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66195#discussion_r312315165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -0,0 +1,422 @@
> [...]
> +         description = "Enable chrome multitouch input (cmt). Touchpad drivers that are configured for chromebooks";
> +      };
> +      atlas = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Enable custom touchpad for selected model";
> +      };
> +      banjo = mkOption {

This is not good, there shouldn't be a separate option for every possible model. Instead I suggest to have a single option like this:
```
{
  models = mkOption {
    type = types.enum [ "atlas" "banjo" ... ];
    default = [];
    example = [ "banjo" ];
    description = "Which models to enable cmt for.";
  };
}
```

Or maybe even not have an option at all and always enable all of them, I don't see any disadvantage of doing that
