From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Wed, 21 Nov 2018 15:23:32 +0000
Message-ID: <50849.rc235430184@nixpkgs.nixlore.dev>
In-Reply-To: <50849.rc235165110@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev> <50849.rc235165110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#discussion_r235430184
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -219,7 +219,9 @@ let
>          // optionalAttrs (config.documentation != []) {
>            Documentation = toString config.documentation; }
>          // optionalAttrs (config.onFailure != []) {
> -          OnFailure = toString config.onFailure;
> +          OnFailure = toString config.onFailure; }
> +        // optionalAttrs (config.startLimitIntervalSec != []) {

@grahamc Could we get your opinion?

@Infinisil You seem to suggest that "Defining as default doesn't trigger generation" is a good thing - I would say the opposite. If I explicitly and concretely specify a parameter (eg `0`), I would want it written to the config file even if it matches the default. Without the intermediate nix layer, I would have explicitly written it to the config myself.

If I explicitly and _abstractly_ specify the parameter as `default`, I don't have a strong opinion on if it should be written to the config. I could go either way.

I guess that's a major part of Nix that perhaps needs more documentation. It aims to be the configuration of all configurations, a superset of all others, and we should be consistent on how we handle different styles of configuration.

Could you elaborate on your thinking when you say "Can use value without having set it (getting an empty list makes sense and is useful)" - While getting an empty list makes sense, I don't see how it's useful if nothing is written out. I guess you mean that you can use the variable the same way whether or not it was specified instead of conditioning on `isDefined`?
