From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Tue, 20 Nov 2018 20:53:41 +0000
Message-ID: <50849.rc235165110@nixpkgs.nixlore.dev>
In-Reply-To: <50849.patch.6f6287fbf974@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev> <50849.patch.6f6287fbf974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#discussion_r235165110
X-GitHub-Login: infinisil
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

Remove the default, add an `options` argument at line 196, then change this here to `options.startLimitIntervalSec.isDefined`
